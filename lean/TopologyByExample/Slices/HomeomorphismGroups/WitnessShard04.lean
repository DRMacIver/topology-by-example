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
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.WheelAdditionalProperties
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RadialMore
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev sp1 := (Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)
private noncomputable abbrev sp2 := (TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp3 := (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)
private noncomputable abbrev sp4 := (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp6 := (ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp7 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
private noncomputable abbrev sp8 := (TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)
private noncomputable abbrev sp9 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp10 := (CofiniteTopology ℕ) ⊕ (Unit)
private noncomputable abbrev sp11 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic4 _ _ Shared00.fact82 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp9)))
private theorem fact3 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  have h8 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h8
  (by
    let X := ℝ
    let h_uncountable := h8
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact4 : ¬(Countable (sp9)) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp9)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic10 _ _ _ Shared00.fact91 fact4 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp9)))
private theorem fact6 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) := TopologyByExample.HomeoGroups.cocountableReal_slh
private theorem fact7 : ¬(DiscreteTopology (sp9)) :=
  propLogic4 _ _ Shared00.fact82 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact8 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic20 _ _ _ _ fact6 Shared00.fact84 fact7 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp9)))
private theorem fact9 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic157 _ _ _ _ fact6 Shared00.fact84 fact7 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp9)))
private theorem fact10 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact11 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic13 _ _ _ Shared00.fact84 Shared00.fact95 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp9)))
private theorem fact12 : TopologyByExample.RadialMore.SigmaConnected (sp9) :=
  have h23 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h23
  (by
    let X := ℝ
    let h_uncountable := h23
    exact (TopologyByExample.RadialMore.cocountable))
private theorem fact13 : PreconnectedSpace (sp9) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.sigma-connected-implies-connected» (X := (sp9)))
private theorem fact14 : LindelofSpace (sp9) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic29 _ _ _ fact14 fact3 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp9)))
private theorem fact16 : ¬(Finite (sp9)) :=
  propLogic4 _ _ Shared00.fact82 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact17 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem fact18 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact19 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ _ Shared00.fact105 Shared00.fact112 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ Shared00.fact99 Shared00.fact120 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact21 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic35 _ _ fact0 («conditional_rule.open-extension-rigid» (X := (sp9)))
private theorem fact22 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := (sp9)))
private theorem fact23 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ fact5 («conditional_rule.open-extension-countable-homeo» (X := (sp9)))
private theorem fact24 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ fact8 («conditional_rule.open-extension-abelian-homeo» (X := (sp9)))
private theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ fact1 («conditional_rule.open-extension-torsion-homeo» (X := (sp9)))
private theorem fact26 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic35 _ _ Shared00.fact82 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty (sp9) := by
  have h50 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h50
  have h49 : Nonempty (sp9) := (by
    let X := ℝ
    let h_uncountable := h50
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h49
private theorem fact28 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h51 : Nonempty (sp9) := condition27
  propLogic154 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp9)))
private theorem fact29 : T0Space (sp5) :=
  propLogic33 _ _ Shared00.fact84 («conditional_rule.open-extension-t0» (X := (sp9)))
private theorem fact30 : ¬(T1Space (sp5)) :=
  have _h57 : Nonempty (sp9) := condition27
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (sp9)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact32 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact33 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact34 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic33 _ _ Shared00.fact92 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp9)))
private theorem fact35 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h67 : Nonempty (sp9) := condition27
  propLogic155 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp9)))
private theorem fact36 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic42 _ («conditional_rule.open-extension-hfpp» (X := (sp9)))
private theorem fact37 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact38 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic35 _ _ fact3 («conditional_rule.open-extension-separable» (X := (sp9)))
private theorem fact39 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic53 _ _ fact38 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact40 : ¬(CompletelyRegularSpace (sp5)) :=
  have _h79 : Nonempty (sp9) := condition27
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp9)))
private theorem fact41 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact42 : ¬(T2Space (sp5)) :=
  have _h83 : Nonempty (sp9) := condition27
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (sp9)))
private theorem fact43 : CompactSpace (sp5) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp9)))
private theorem fact44 : PreconnectedSpace (sp5) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (sp9)))
private theorem fact45 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h90 : Nonempty (sp9) := condition27
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (sp9)))
private theorem fact46 : ¬(DiscreteTopology (sp5)) :=
  have _h93 : Nonempty (sp9) := condition27
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (sp9)))
private theorem fact47 : ¬(Finite (sp5)) :=
  propLogic35 _ _ fact16 («conditional_rule.open-extension-finite» (X := (sp9)))
private theorem fact48 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := by
  have h102 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h101 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact48 h102
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h103 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h100 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact49 h103
  exact h100
private theorem fact51 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.abelian
private theorem fact52 : T0Space TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.t0Space
private theorem fact53 : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.not_t1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := by
  have h105 : (R0Space TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h104 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := propLogic28 (R0Space TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact52 fact53 h105
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h106 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h99 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := propLogic66 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) fact50 fact51 fact54 h106
  exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h107 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.rigid-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X)
  have h98 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact55 h107
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp7)) := by
  have h108 : (((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X)))
  have h97 : ¬(TopologyByExample.RigidSpace (sp7)) := propLogic41 (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact56 h108
  exact h97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h112 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h111 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic22 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact50 fact54 h112
  exact h111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h113 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)
  have h110 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact58 h113
  exact h110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := by
  have h114 : (((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h109 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := propLogic41 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact59 h114
  exact h109
private theorem fact61 : Countable TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : Countable (sp7) := by
  have h117 : ((Countable (sp7)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-countable» (X := X) : (Countable (sp7)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X))
  have h116 : Countable (sp7) := propLogic26 (Countable (sp7)) (Countable TopologyByExample.Spaces.GapGrid.X) fact61 h117
  exact h116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.HomogeneousSpace (sp7) := by
  have h120 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp7))
  have h119 : TopologyByExample.HomogeneousSpace (sp7) := propLogic1 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact49 h120
  exact h119
private theorem fact64 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := TopologyByExample.Spaces.GapGrid.refined_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : TopologyByExample.UniquelyHomogeneousSpace (sp7) := by
  have h121 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.UniquelyHomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace (sp7))
  have h118 : TopologyByExample.UniquelyHomogeneousSpace (sp7) := propLogic19 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact63 fact64 h121
  exact h118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : TopologyByExample.CountableHomeomorphismGroup (sp7) := by
  have h122 : (Countable (sp7)) → (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp7))
  have h115 : TopologyByExample.CountableHomeomorphismGroup (sp7) := propLogic9 (Countable (sp7)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact62 fact65 h122
  exact h115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
  have h124 : (((TopologyByExample.TorsionHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h123 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) := propLogic41 (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact58 h124
  exact h123
private theorem fact68 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) := TopologyByExample.Spaces.GapGrid.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := by
  have h126 : (TopologyByExample.BihomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp7))
  have h125 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact64 fact67 h126
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := by
  have h128 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) → (TopologyByExample.BihomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp7) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp7))
  have h127 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) fact69 h128
  exact h127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h131 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h130 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact49 h131
  exact h130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := by
  have h132 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp7))
  have h129 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact71 h132
  exact h129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : TopologyByExample.OpenOrbitsSpace (sp7) := by
  have h134 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace (sp7)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp7))
  have h133 : TopologyByExample.OpenOrbitsSpace (sp7) := propLogic1 (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact50 h134
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h140 : (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h139 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := propLogic13 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact52 fact53 h140
  exact h139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h141 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h138 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := propLogic4 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact74 h141
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
  have h142 : (Subsingleton TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := X) : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h137 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := propLogic4 (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact75 h142
  exact h137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := by
  have h143 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) → (Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.GapGrid.X)
  have h136 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact48 fact76 h143
  exact h136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := by
  have h144 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X)))
  have h135 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := propLogic41 (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) fact77 h144
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : T1Space (sp7) := by
  have h148 : (((T1Space (sp7)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp7))))
  have h147 : T1Space (sp7) := propLogic42 (T1Space (sp7)) h148
  exact h147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : T0Space (sp7) := by
  have h149 : (T1Space (sp7)) → (T0Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : T1Space (sp7) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp7))
  have h146 : T0Space (sp7) := propLogic1 (T0Space (sp7)) (T1Space (sp7)) fact79 h149
  exact h146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(DiscreteTopology (sp7)) := by
  have h151 : (DiscreteTopology (sp7)) → (TopologyByExample.CompactOpenHomeoGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : DiscreteTopology (sp7) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp7))
  have h150 : ¬(DiscreteTopology (sp7)) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup (sp7)) (DiscreteTopology (sp7)) fact68 h151
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := by
  have h152 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (T0Space (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    let : T0Space (sp7) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h145 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (T0Space (sp7)) fact64 fact80 fact81 h152
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := by
  have h154 : (Countable (sp7)) → (¬(DiscreteTopology (sp7))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)))
  have h153 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := propLogic30 (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) (DiscreteTopology (sp7)) fact62 fact81 h154
  exact h153
private theorem fact84 : PreirreducibleSpace (sp7) := TopologyByExample.Spaces.GapGrid.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(Subsingleton (sp7)) := by
  have h158 : ((Subsingleton (sp7)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp7)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X))
  have h157 : ¬(Subsingleton (sp7)) := propLogic43 (Subsingleton (sp7)) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact76 h158
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(T2Space (sp7)) := by
  have h159 : (PreirreducibleSpace (sp7)) → (T2Space (sp7)) → (Subsingleton (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : PreirreducibleSpace (sp7) := h1
    let : T2Space (sp7) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (sp7))
  have h156 : ¬(T2Space (sp7)) := propLogic22 (PreirreducibleSpace (sp7)) (Subsingleton (sp7)) (T2Space (sp7)) fact84 fact85 h159
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := by
  have h160 : (T0Space (sp7)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : T0Space (sp7) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp7))
  have h155 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) (T0Space (sp7)) (T2Space (sp7)) fact80 fact86 h160
  exact h155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h163 : (CompactSpace TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h162 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic65 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact52 fact50 fact53 h163
  exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(CompactSpace (sp7)) := by
  have h164 : ((CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X))
  have h161 : ¬(CompactSpace (sp7)) := propLogic43 (CompactSpace (sp7)) (CompactSpace TopologyByExample.Spaces.GapGrid.X) fact88 h164
  exact h161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologyByExample.StronglyConnectedSpace (sp7) := by
  have h167 : (PreirreducibleSpace (sp7)) → (TopologyByExample.StronglyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : PreirreducibleSpace (sp7) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp7))
  have h166 : TopologyByExample.StronglyConnectedSpace (sp7) := propLogic0 (PreirreducibleSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact84 h167
  exact h166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : PreconnectedSpace (sp7) := by
  have h168 : (TopologyByExample.StronglyConnectedSpace (sp7)) → (PreconnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp7) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp7))
  have h165 : PreconnectedSpace (sp7) := propLogic1 (PreconnectedSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact90 h168
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := by
  have h170 : (TopologicalSpace.MetrizableSpace (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp7) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp7))
  have h169 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp7)) (T2Space (sp7)) fact86 h170
  exact h169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := by
  have h173 : (Finite TopologyByExample.Spaces.GapGrid.X) → (CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h172 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := propLogic4 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact88 h173
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(Finite (sp7)) := by
  have h174 : ((Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X))
  have h171 : ¬(Finite (sp7)) := propLogic43 (Finite (sp7)) (Finite TopologyByExample.Spaces.GapGrid.X) fact93 h174
  exact h171
private theorem fact95 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic43 _ _ Shared01.fact133 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact96 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic43 _ _ Shared01.fact130 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact97 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic43 _ _ Shared01.fact126 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact98 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic43 _ _ Shared01.fact115 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact99 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic43 _ _ Shared01.fact136 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact100 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic43 _ _ Shared01.fact121 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h188 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h188
private theorem fact102 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h189 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition101
  propLogic154 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact103 : T0Space (sp0) :=
  propLogic26 _ _ Shared01.fact135 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact104 : ¬(T1Space (sp0)) :=
  have _h195 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition101
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic13 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact106 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact107 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact108 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic43 _ _ Shared01.fact131 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact109 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h205 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition101
  propLogic155 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact110 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic42 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact111 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h212 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition101
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact113 : ¬(T2Space (sp0)) :=
  have _h216 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition101
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact114 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ _ fact103 fact113 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact115 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ Shared01.fact113 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact116 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact117 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact118 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact119 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ Shared01.fact112 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact120 : ¬(DiscreteTopology (sp0)) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact121 : ¬(Finite (sp0)) :=
  propLogic43 _ _ Shared01.fact114 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h234 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp7))))
  have h233 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic93 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (Circle × unitInterval)) (TopologyByExample.RigidSpace (sp7)) Shared03.fact96 h234
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h236 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))))
  have h235 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic93 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) Shared03.fact86 h236
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h238 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp7))))
  have h237 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic93 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) Shared03.fact81 h238
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h240 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7))))
  have h239 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic93 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) Shared03.fact57 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h242 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))))
  have h241 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic93 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) Shared03.fact109 h242
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h244 : (((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))))
  have h243 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic81 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact68 h244
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty Circle := by
  have h247 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty unitInterval := by
  have h249 : Nonempty unitInterval := inferInstance
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty (Circle × unitInterval) := by
  have h248 : Nonempty Circle := condition128
  let : Nonempty Circle := h248
  have h250 : Nonempty unitInterval := condition129
  let : Nonempty unitInterval := h250
  have h246 : Nonempty (Circle × unitInterval) := inferInstance
  exact h246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty (sp7) := by
  have h252 : Nonempty (sp7) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h251 : Nonempty (Circle × unitInterval) := condition130
  have h253 : Nonempty (sp7) := condition131
  have h254 : (((PreconnectedSpace (Circle × unitInterval)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)))) := by
    clear * - h251 h253
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    let : Nonempty (Circle × unitInterval) := h251
    let : Nonempty (sp7) := h253
    exact («conditional_rule.sum-abelian-summand-not-homogeneous» (X := X) (Y := Y) : ((PreconnectedSpace (Circle × unitInterval)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))))
  have h245 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic158 (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (PreconnectedSpace (Circle × unitInterval)) (TopologyByExample.HomogeneousSpace (sp1)) Shared03.fact72 fact64 Shared03.fact57 h254
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h256 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h255 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact132 h256
  exact h255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(PreconnectedSpace (sp1)) := by
  have h259 : Nonempty (Circle × unitInterval) := condition130
  have h260 : Nonempty (sp7) := condition131
  have h261 : (((PreconnectedSpace (sp1)) → False)) := by
    clear * - h259 h260
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    let : Nonempty (Circle × unitInterval) := h259
    let : Nonempty (sp7) := h260
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp1)) → False))
  have h258 : ¬(PreconnectedSpace (sp1)) := propLogic88 (PreconnectedSpace (sp1)) h261
  exact h258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TotallySeparatedSpace (sp1)) := by
  have h263 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (sp7)))
  have h262 : ¬(TotallySeparatedSpace (sp1)) := propLogic89 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (Circle × unitInterval)) (TotallySeparatedSpace (sp7)) Shared03.fact113 h263
  exact h262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h264 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h257 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic90 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact134 fact135 h264
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(DiscreteTopology (sp1)) := by
  have h267 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (sp7)))
  have h266 : ¬(DiscreteTopology (sp1)) := propLogic89 (DiscreteTopology (sp1)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (sp7)) Shared03.fact82 h267
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h268 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h265 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic91 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact134 fact137 h268
  exact h265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h270 : (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h269 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) Shared03.fact87 fact72 h270
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h272 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (sp7)))
  have h271 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic89 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) (TopologyByExample.OpenOrbitsSpace (sp7)) Shared03.fact94 h272
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h274 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7))))
  have h273 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic97 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) Shared03.fact91 fact78 h274
  exact h273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h276 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)))
  have h275 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) Shared03.fact102 h276
  exact h275
private theorem fact143 : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h281 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h280 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic0 (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact143 h281
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : FirstCountableTopology (sp7) := by
  have h282 : (((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp7)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-first-countable» (X := X) : ((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp7))))
  have h279 : FirstCountableTopology (sp7) := propLogic159 (Countable TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology (sp7)) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact61 fact144 h282
  exact h279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : SecondCountableTopology (sp7) := by
  have h283 : (Countable (sp7)) → (FirstCountableTopology (sp7)) → (SecondCountableTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    let : FirstCountableTopology (sp7) := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology (sp7))
  have h278 : SecondCountableTopology (sp7) := propLogic44 (Countable (sp7)) (FirstCountableTopology (sp7)) (SecondCountableTopology (sp7)) fact62 fact145 h283
  exact h278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h284 : (((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp7)) → (DiscreteTopology (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp7)) → (DiscreteTopology (sp7))))
  have h277 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic160 (Countable (Circle × unitInterval)) (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (sp7)) (SecondCountableTopology (Circle × unitInterval)) (SecondCountableTopology (sp7)) Shared03.fact101 fact146 fact62 fact81 h284
  exact h277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp7)) := by
  have h289 : (TopologyByExample.StronglyConnectedSpace (sp7)) → (TopologyByExample.FunctionallyHausdorffSpace (sp7)) → (Subsingleton (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (sp7) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (sp7) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (sp7))
  have h288 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp7)) := propLogic13 (TopologyByExample.FunctionallyHausdorffSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) (Subsingleton (sp7)) fact90 fact85 h289
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(CompletelyRegularSpace (sp7)) := by
  have h290 : (CompletelyRegularSpace (sp7)) → (T0Space (sp7)) → (TopologyByExample.FunctionallyHausdorffSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : CompletelyRegularSpace (sp7) := h1
    let : T0Space (sp7) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (sp7))
  have h287 : ¬(CompletelyRegularSpace (sp7)) := propLogic3 (CompletelyRegularSpace (sp7)) (TopologyByExample.FunctionallyHausdorffSpace (sp7)) (T0Space (sp7)) fact80 fact148 h290
  exact h287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(CompletelyRegularSpace (sp1)) := by
  have h291 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (sp7)))
  have h286 : ¬(CompletelyRegularSpace (sp1)) := propLogic83 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (Circle × unitInterval)) (CompletelyRegularSpace (sp7)) fact149 h291
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h292 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h285 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact150 h292
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : T1Space (sp1) := by
  have h294 : ((T1Space (sp1)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (sp7)))
  have h293 : T1Space (sp1) := propLogic85 (T1Space (sp1)) (T1Space (Circle × unitInterval)) (T1Space (sp7)) Shared03.fact108 fact79 h294
  exact h293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(T2Space (sp1)) := by
  have h296 : ((T2Space (sp1)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (sp7)))
  have h295 : ¬(T2Space (sp1)) := propLogic83 (T2Space (sp1)) (T2Space (Circle × unitInterval)) (T2Space (sp7)) fact86 h296
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(CompactSpace (sp1)) := by
  have h298 : ((CompactSpace (sp1)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (sp7)))
  have h297 : ¬(CompactSpace (sp1)) := propLogic83 (CompactSpace (sp1)) (CompactSpace (Circle × unitInterval)) (CompactSpace (sp7)) fact89 h298
  exact h297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h300 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (sp7)))
  have h299 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic83 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) (TopologicalSpace.MetrizableSpace (sp7)) fact92 h300
  exact h299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(Finite (sp1)) := by
  have h302 : ((Finite (sp1)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (sp7)))
  have h301 : ¬(Finite (sp1)) := propLogic89 (Finite (sp1)) (Finite (Circle × unitInterval)) (Finite (sp7)) Shared03.fact84 h302
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : T0Space (sp1) := by
  have h304 : ((T0Space (sp1)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (sp7)))
  have h303 : T0Space (sp1) := propLogic85 (T0Space (sp1)) (T0Space (Circle × unitInterval)) (T0Space (sp7)) Shared03.fact106 fact80 h304
  exact h303
private theorem fact158 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact159 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared02.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact160 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared02.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact161 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared02.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact162 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared02.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact163 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic99 _ _ _ Shared02.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h318 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h318
private theorem fact165 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h319 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition164
  have _h320 : Nonempty (sp9) := condition27
  propLogic104 _ _ _ Shared02.fact38 Shared00.fact94 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact166 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact167 : ¬(PreconnectedSpace (sp6)) :=
  have _h326 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition164
  have _h327 : Nonempty (sp9) := condition27
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact168 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic110 _ _ _ Shared00.fact96 («conditional_rule.sum-totally-separated» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact169 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact167 fact168 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact170 : ¬(DiscreteTopology (sp6)) :=
  propLogic101 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact171 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact167 fact170 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact172 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic47 _ _ _ Shared02.fact34 Shared00.fact92 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact173 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic102 _ _ _ Shared02.fact40 fact10 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact174 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic103 _ _ _ Shared02.fact36 Shared00.fact93 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact175 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic102 _ _ _ Shared02.fact42 fact6 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact176 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic47 _ _ _ Shared02.fact26 Shared00.fact90 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact177 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic110 _ _ _ Shared00.fact89 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact178 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact179 : T1Space (sp6) :=
  propLogic102 _ _ _ Shared02.fact46 Shared00.fact83 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact180 : ¬(T2Space (sp6)) :=
  propLogic110 _ _ _ Shared00.fact95 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact181 : ¬(CompactSpace (sp6)) :=
  propLogic101 _ _ _ Shared02.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact182 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic110 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact183 : ¬(Finite (sp6)) :=
  propLogic101 _ _ _ Shared02.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact184 : T0Space (sp6) :=
  propLogic102 _ _ _ Shared02.fact44 Shared00.fact84 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact185 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic93 _ _ _ fact0 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (Unit)))
private theorem fact186 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic93 _ _ _ fact2 («conditional_rule.sum-finite-homeo-reflects» (X := (sp9)) (Y := (Unit)))
private theorem fact187 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic93 _ _ _ fact5 («conditional_rule.sum-countable-homeo-reflects» (X := (sp9)) (Y := (Unit)))
private theorem fact188 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic93 _ _ _ fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp9)) (Y := (Unit)))
private theorem fact189 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic93 _ _ _ fact1 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp9)) (Y := (Unit)))
private theorem fact190 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic93 _ _ _ Shared00.fact82 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (sp9)) (Y := (Unit)))
private theorem fact191 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic22 _ _ _ fact13 fact7 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nonempty Unit := by
  have h378 : Nonempty Unit := inferInstance
  exact h378
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h377 : Nonempty (sp9) := condition27
  have _h379 : Nonempty Unit := condition192
  propLogic124 _ _ _ _ _ fact191 Shared01.fact217 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (Unit)))
private theorem fact194 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact195 : ¬(PreconnectedSpace (sp8)) :=
  have _h385 : Nonempty (sp9) := condition27
  have _h386 : Nonempty Unit := condition192
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (Unit)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic89 _ _ _ Shared00.fact96 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (Unit)))
private theorem fact197 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact195 fact196 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact198 : ¬(DiscreteTopology (sp8)) :=
  propLogic89 _ _ _ fact7 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (Unit)))
private theorem fact199 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact195 fact198 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact200 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic14 _ _ _ Shared00.fact92 Shared01.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (sp9)) (Y := (Unit)))
private theorem fact201 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic85 _ _ _ fact10 Shared01.fact208 («conditional_rule.sum-open-orbits» (X := (sp9)) (Y := (Unit)))
private theorem fact202 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic13 _ _ _ Shared00.fact85 fact3 (fun _ _ ↦ «conditional_rule.hyperconnected-isolated-point-implies-separable» (X := (sp9)))
private theorem fact203 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h402 : Nonempty (sp9) := condition27
  have _h403 : Nonempty Unit := condition192
  propLogic106 _ _ _ _ Shared01.fact198 Shared01.fact205 fact202 («conditional_rule.sum-nd-hfpp-right» (X := (sp9)) (Y := (Unit)))
private theorem fact204 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic85 _ _ _ fact6 Shared01.fact212 («conditional_rule.sum-strongly-locally-homogeneous» (X := (sp9)) (Y := (Unit)))
private theorem fact205 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic14 _ _ _ Shared00.fact90 Shared01.fact199 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp9)) (Y := (Unit)))
private theorem fact206 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic89 _ _ _ Shared00.fact89 («conditional_rule.sum-completely-regular» (X := (sp9)) (Y := (Unit)))
private theorem fact207 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact208 : T1Space (sp8) :=
  propLogic85 _ _ _ Shared00.fact83 Shared01.fact215 («conditional_rule.sum-t1» (X := (sp9)) (Y := (Unit)))
private theorem fact209 : ¬(T2Space (sp8)) :=
  propLogic89 _ _ _ Shared00.fact95 («conditional_rule.sum-t2» (X := (sp9)) (Y := (Unit)))
private theorem fact210 : ¬(CompactSpace (sp8)) :=
  propLogic89 _ _ _ Shared00.fact81 («conditional_rule.sum-compact» (X := (sp9)) (Y := (Unit)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic89 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (sp9)) (Y := (Unit)))
private theorem fact212 : ¬(Finite (sp8)) :=
  propLogic89 _ _ _ fact16 («conditional_rule.sum-finite» (X := (sp9)) (Y := (Unit)))
private theorem fact213 : T0Space (sp8) :=
  propLogic85 _ _ _ Shared00.fact84 Shared01.fact213 («conditional_rule.sum-t0» (X := (sp9)) (Y := (Unit)))
private theorem fact214 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ Shared03.fact168 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact215 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ _ Shared03.fact152 Shared03.fact154 fact215 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic41 _ _ fact216 («conditional_rule.one-point-compactification-rigid» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact218 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ fact217 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact219 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact95 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact220 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact86 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact221 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact79 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact222 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact107 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h444 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition224 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h446 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h446
private theorem fact225 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h445 : Nontrivial TopologyByExample.SierpinskiCube := condition223
  have _h447 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition224
  propLogic108 _ _ _ _ _ Shared00.fact257 Shared01.fact108 Shared00.fact251 Shared01.fact83 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact226 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h450 : Nontrivial TopologyByExample.SierpinskiCube := condition223
  have _h451 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition224
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact257 Shared01.fact108 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact227 : T0Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact252 Shared01.fact104 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact228 : ¬(T1Space (sp2)) :=
  propLogic101 _ _ _ Shared00.fact253 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact229 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ _ fact227 fact228 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty TopologyByExample.SierpinskiCube := by
  have h461 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h461
private theorem fact231 : ¬(PreconnectedSpace (sp2)) :=
  have _h462 : Nonempty TopologyByExample.SierpinskiCube := condition230
  have _h463 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition224
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact232 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ Shared00.fact274 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact233 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact231 fact232 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact234 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 _ _ Shared03.fact155 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact235 : ¬(DiscreteTopology (sp2)) :=
  propLogic110 _ _ _ fact234 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact236 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact231 fact235 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact237 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h475 : Nontrivial TopologyByExample.SierpinskiCube := condition223
  have _h476 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition224
  propLogic84 _ _ _ _ Shared00.fact257 Shared01.fact108 Shared01.fact97 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact238 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ _ Shared01.fact96 fact234 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact239 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic110 _ _ _ fact238 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact240 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h483 : Nontrivial TopologyByExample.SierpinskiCube := condition223
  have _h484 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition224
  propLogic92 _ _ _ _ Shared00.fact257 Shared01.fact108 Shared00.fact266 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact241 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact242 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic110 _ _ _ fact241 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact243 : TopologicalSpace.SeparableSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared00.fact271 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact244 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h493 : Nontrivial TopologyByExample.SierpinskiCube := condition223
  have _h494 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition224
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ fact243 Shared01.fact102 Shared00.fact257 Shared01.fact108 Shared00.fact261 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact245 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic101 _ _ _ Shared00.fact256 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact247 : ¬(T2Space (sp2)) :=
  propLogic101 _ _ _ Shared00.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact248 : CompactSpace (sp2) :=
  propLogic102 _ _ _ Shared00.fact250 Shared01.fact80 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact249 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic110 _ _ _ Shared01.fact100 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact250 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic43 _ _ Shared03.fact156 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact251 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ fact250 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact252 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact253 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp11)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact254 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp11)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact255 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp11)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact256 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp11)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition257 : Nontrivial (CofiniteTopology ℕ) := by
  have h522 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h522
  have h521 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h522
    exact (inferInstance))
  exact h521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition258 : Nonempty ℕ := by
  have h525 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h525
  have h524 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h525
    exact (inferInstance))
  exact h524
private theorem fact259 : TopologyByExample.CompactOpenHomeoGroup (sp11) :=
  have _h523 : Nontrivial (CofiniteTopology ℕ) := condition257
  have _h526 : Nonempty ℕ := condition258
  propLogic82 _ _ _ _ _ Shared00.fact111 Shared03.fact281 Shared00.fact104 Shared03.fact282 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact260 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h529 : Nontrivial (CofiniteTopology ℕ) := condition257
  have _h530 : Nonempty ℕ := condition258
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 Shared03.fact281 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact261 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty (CofiniteTopology ℕ) := by
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  have h536 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h537
    exact (inferInstance))
  exact h536
private theorem fact263 : ¬(PreconnectedSpace (sp11)) :=
  have _h538 : Nonempty (CofiniteTopology ℕ) := condition262
  have _h539 : Nonempty ℕ := condition258
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact264 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact265 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp11)) :=
  propLogic90 _ _ _ fact263 fact264 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp11)) (h2 := h2))
private theorem fact266 : ¬(DiscreteTopology (sp11)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact267 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp11)) :=
  propLogic91 _ _ _ fact263 fact266 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp11)) (h2 := h2))
private theorem fact268 : TopologyByExample.FinitelyManyOrbitsSpace (sp11) :=
  propLogic14 _ _ _ Shared00.fact118 Shared02.fact138 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact269 : TopologyByExample.OpenOrbitsSpace (sp11) :=
  propLogic85 _ _ _ Shared00.fact122 Shared02.fact143 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp11)) :=
  propLogic97 _ _ _ Shared00.fact119 Shared02.fact139 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact271 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp11) :=
  propLogic85 _ _ _ Shared00.fact97 Shared02.fact142 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact272 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic162 _ _ _ _ _ _ _ Shared00.fact106 Shared02.fact146 Shared00.fact105 Shared00.fact101 («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact273 : ¬(CompletelyRegularSpace (sp11)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact274 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp11)))
private theorem fact275 : T1Space (sp11) :=
  propLogic85 _ _ _ Shared00.fact98 Shared02.fact150 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact276 : ¬(T2Space (sp11)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact277 : ¬(CompactSpace (sp11)) :=
  propLogic83 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologicalSpace.MetrizableSpace (sp11)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact279 : ¬(Finite (sp11)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact280 : T0Space (sp11) :=
  propLogic85 _ _ _ Shared00.fact99 Shared03.fact279 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact282 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact283 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact284 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact285 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact286 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  have _h585 : Nontrivial (CofiniteTopology ℕ) := condition257
  have _h586 : Nonempty Unit := condition192
  propLogic82 _ _ _ _ _ Shared00.fact111 Shared01.fact217 Shared00.fact104 Shared01.fact196 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact287 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h589 : Nontrivial (CofiniteTopology ℕ) := condition257
  have _h590 : Nonempty Unit := condition192
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 Shared01.fact217 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact288 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact289 : ¬(PreconnectedSpace (sp10)) :=
  have _h596 : Nonempty (CofiniteTopology ℕ) := condition262
  have _h597 : Nonempty Unit := condition192
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact290 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact291 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic90 _ _ _ fact289 fact290 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact292 : ¬(DiscreteTopology (sp10)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact293 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic91 _ _ _ fact289 fact292 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact294 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic14 _ _ _ Shared00.fact118 Shared01.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact295 : TopologyByExample.OpenOrbitsSpace (sp10) :=
  propLogic85 _ _ _ Shared00.fact122 Shared01.fact208 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact296 : TopologyByExample.HomeomorphismFixedPointProperty (sp10) :=
  have _h611 : Nontrivial (CofiniteTopology ℕ) := condition257
  have _h612 : Nonempty Unit := condition192
  propLogic92 _ _ _ _ Shared00.fact111 Shared01.fact217 Shared01.fact205 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact297 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp10) :=
  propLogic85 _ _ _ Shared00.fact97 Shared01.fact212 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact298 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic162 _ _ _ _ _ _ _ Shared00.fact106 Shared01.fact210 Shared00.fact105 Shared00.fact101 («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact299 : ¬(CompletelyRegularSpace (sp10)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact300 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp10)))
private theorem fact301 : T1Space (sp10) :=
  propLogic85 _ _ _ Shared00.fact98 Shared01.fact215 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact302 : ¬(T2Space (sp10)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact303 : CompactSpace (sp10) :=
  propLogic85 _ _ _ Shared00.fact103 Shared01.fact195 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact304 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact305 : ¬(Finite (sp10)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact306 : T0Space (sp10) :=
  propLogic85 _ _ _ Shared00.fact99 Shared01.fact213 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h635 : (((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace Bool)))
  have h634 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic99 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp7)) fact57 h635
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h637 : (((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)))
  have h636 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic99 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) fact60 h637
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) := by
  have h640 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.HasIsolatedPoint (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    let : TopologyByExample.HasIsolatedPoint (sp7) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h639 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) := propLogic10 (DiscreteTopology (sp7)) (TopologyByExample.HasIsolatedPoint (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) fact63 fact81 h640
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty Bool := by
  have h643 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h643
  have h642 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h643
    exact (inferInstance))
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.CountableHomeomorphismGroup (sp3) := by
  have h641 : Nonempty (sp7) := condition131
  have h644 : Nonempty Bool := condition310
  have h645 : (((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * - h641 h644
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h641
    let : Nonempty Bool := h644
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h638 : TopologyByExample.CountableHomeomorphismGroup (sp3) := propLogic130 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp7)) Shared03.fact1 fact66 Shared03.fact117 fact309 h645
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h647 : Nonempty (sp7) := condition131
  have h648 : Nonempty Bool := condition310
  have h649 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp3)))) := by
    clear * - h647 h648
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h647
    let : Nonempty Bool := h648
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp3))))
  have h646 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic130 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp7)) Shared03.fact1 fact64 Shared03.fact114 fact309 h649
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h651 : (((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)))
  have h650 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic99 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact67 h651
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h653 : (((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup Bool)))
  have h652 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic99 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact68 h653
  exact h652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : LocallyConnectedSpace (sp7) := by
  have h657 : (PreirreducibleSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : PreirreducibleSpace (sp7) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (sp7))
  have h656 : LocallyConnectedSpace (sp7) := propLogic0 (PreirreducibleSpace (sp7)) (LocallyConnectedSpace (sp7)) fact84 h657
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TotallyDisconnectedSpace (sp7)) := by
  have h658 : (LocallyConnectedSpace (sp7)) → (TotallyDisconnectedSpace (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : LocallyConnectedSpace (sp7) := h1
    let : TotallyDisconnectedSpace (sp7) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h655 : ¬(TotallyDisconnectedSpace (sp7)) := propLogic46 (DiscreteTopology (sp7)) (LocallyConnectedSpace (sp7)) (TotallyDisconnectedSpace (sp7)) fact315 fact81 h658
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h659 : Nonempty (sp7) := condition131
  have h660 : Nonempty Bool := condition310
  have h661 : (((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace (sp7)))) := by
    clear * - h659 h660
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h659
    let : Nonempty Bool := h660
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace (sp7))))
  have h654 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic163 (TopologyByExample.HomogeneousSpace (sp3)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp7)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp7)) fact316 Shared03.fact49 h661
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h663 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp3))
  have h662 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) fact317 h663
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(PreconnectedSpace (sp3)) := by
  have h666 : Nonempty (sp7) := condition131
  have h667 : Nonempty Bool := condition310
  have h668 : (((PreconnectedSpace (sp3)) → False)) := by
    clear * - h666 h667
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h666
    let : Nonempty Bool := h667
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp3)) → False))
  have h665 : ¬(PreconnectedSpace (sp3)) := propLogic88 (PreconnectedSpace (sp3)) h668
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TotallySeparatedSpace (sp7)) := by
  have h671 : (TotallySeparatedSpace (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TotallySeparatedSpace (sp7) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (sp7))
  have h670 : ¬(TotallySeparatedSpace (sp7)) := propLogic4 (T2Space (sp7)) (TotallySeparatedSpace (sp7)) fact86 h671
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TotallySeparatedSpace (sp3)) := by
  have h672 : ((TotallySeparatedSpace (sp3)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp3)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Bool))
  have h669 : ¬(TotallySeparatedSpace (sp3)) := propLogic101 (TotallySeparatedSpace (sp3)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp7)) fact320 h672
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h673 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (¬(PreconnectedSpace (sp3))) → (TotallySeparatedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp3))
  have h664 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic90 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) (TotallySeparatedSpace (sp3)) fact319 fact321 h673
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(DiscreteTopology (sp3)) := by
  have h676 : ((DiscreteTopology (sp3)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp3)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Bool))
  have h675 : ¬(DiscreteTopology (sp3)) := propLogic101 (DiscreteTopology (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp7)) fact81 h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h677 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (¬(PreconnectedSpace (sp3))) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp3))
  have h674 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic91 (PreconnectedSpace (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact319 fact323 h677
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h679 : (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h678 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic47 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) fact72 Shared03.fact119 h679
  exact h678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h681 : ((TopologyByExample.OpenOrbitsSpace (sp3)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp3)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Bool))
  have h680 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic102 (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp7)) fact73 Shared03.fact121 h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h683 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool)))
  have h682 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic103 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) fact78 Shared03.fact28 h683
  exact h682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h685 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool))
  have h684 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic101 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) fact82 h685
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h687 : (((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable Bool) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable Bool) → (DiscreteTopology Bool)))
  have h686 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic164 (Countable Bool) (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp7)) (SecondCountableTopology Bool) (SecondCountableTopology (sp7)) fact146 Shared03.fact40 fact62 fact81 h687
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(CompletelyRegularSpace (sp3)) := by
  have h690 : ((CompletelyRegularSpace (sp3)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp3)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Bool))
  have h689 : ¬(CompletelyRegularSpace (sp3)) := propLogic101 (CompletelyRegularSpace (sp3)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp7)) fact149 h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h691 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (CompletelyRegularSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp3))
  have h688 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (CompletelyRegularSpace (sp3)) fact330 h691
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : T1Space (sp3) := by
  have h693 : ((T1Space (sp3)) ↔ (T1Space (sp7)) ∧ (T1Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp3)) ↔ (T1Space (sp7)) ∧ (T1Space Bool))
  have h692 : T1Space (sp3) := propLogic102 (T1Space (sp3)) (T1Space Bool) (T1Space (sp7)) fact79 Shared03.fact46 h693
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(T2Space (sp3)) := by
  have h695 : ((T2Space (sp3)) ↔ (T2Space (sp7)) ∧ (T2Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp3)) ↔ (T2Space (sp7)) ∧ (T2Space Bool))
  have h694 : ¬(T2Space (sp3)) := propLogic101 (T2Space (sp3)) (T2Space Bool) (T2Space (sp7)) fact86 h695
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(CompactSpace (sp3)) := by
  have h697 : ((CompactSpace (sp3)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp3)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Bool))
  have h696 : ¬(CompactSpace (sp3)) := propLogic101 (CompactSpace (sp3)) (CompactSpace Bool) (CompactSpace (sp7)) fact89 h697
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h699 : ((TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Bool))
  have h698 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic101 (TopologicalSpace.MetrizableSpace (sp3)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp7)) fact92 h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(Finite (sp3)) := by
  have h701 : ((Finite (sp3)) ↔ (Finite (sp7)) ∧ (Finite Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp3)) ↔ (Finite (sp7)) ∧ (Finite Bool))
  have h700 : ¬(Finite (sp3)) := propLogic101 (Finite (sp3)) (Finite Bool) (Finite (sp7)) fact94 h701
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : T0Space (sp3) := by
  have h703 : ((T0Space (sp3)) ↔ (T0Space (sp7)) ∧ (T0Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp3)) ↔ (T0Space (sp7)) ∧ (T0Space Bool))
  have h702 : T0Space (sp3) := propLogic102 (T0Space (sp3)) (T0Space Bool) (T0Space (sp7)) fact80 Shared03.fact3 h703
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h705 : (((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace Unit)))
  have h704 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic93 (TopologyByExample.RigidSpace (sp4)) (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace Unit) fact57 h705
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h707 : (((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h706 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic93 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact60 h707
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h709 : Nonempty (sp7) := condition131
  have h710 : Nonempty Unit := condition192
  have h711 : (((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp4)))) := by
    clear * - h709 h710
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h709
    let : Nonempty Unit := h710
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp4))))
  have h708 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic118 (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.CountableHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) Shared01.fact198 fact66 Shared01.fact200 fact309 h711
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := by
  have h713 : Nonempty (sp7) := condition131
  have h714 : Nonempty Unit := condition192
  have h715 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp4)))) := by
    clear * - h713 h714
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h713
    let : Nonempty Unit := h714
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp4))))
  have h712 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := propLogic118 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) Shared01.fact198 fact64 Shared01.fact192 fact309 h715
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
  have h717 : (((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)))
  have h716 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := propLogic93 (TopologyByExample.TorsionHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup Unit) fact67 h717
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) := by
  have h719 : (((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup Unit)))
  have h718 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) := propLogic93 (TopologyByExample.CompactOpenHomeoGroup (sp4)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) (TopologyByExample.CompactOpenHomeoGroup Unit) fact68 h719
  exact h718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := by
  have h721 : Nonempty (sp7) := condition131
  have h722 : Nonempty Unit := condition192
  have h723 : (((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace (sp7)))) := by
    clear * - h721 h722
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h721
    let : Nonempty Unit := h722
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace (sp7))))
  have h720 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := propLogic124 (TopologyByExample.HomogeneousSpace (sp4)) (LocallyCompactSpace (sp7)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp7)) (TotallyDisconnectedSpace Unit) fact316 Shared01.fact217 h723
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h725 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h724 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact344 h725
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(PreconnectedSpace (sp4)) := by
  have h728 : Nonempty (sp7) := condition131
  have h729 : Nonempty Unit := condition192
  have h730 : (((PreconnectedSpace (sp4)) → False)) := by
    clear * - h728 h729
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h728
    let : Nonempty Unit := h729
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp4)) → False))
  have h727 : ¬(PreconnectedSpace (sp4)) := propLogic88 (PreconnectedSpace (sp4)) h730
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TotallySeparatedSpace (sp4)) := by
  have h732 : ((TotallySeparatedSpace (sp4)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp4)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Unit))
  have h731 : ¬(TotallySeparatedSpace (sp4)) := propLogic89 (TotallySeparatedSpace (sp4)) (TotallySeparatedSpace (sp7)) (TotallySeparatedSpace Unit) fact320 h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h733 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (¬(PreconnectedSpace (sp4))) → (TotallySeparatedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp4))
  have h726 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic90 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) (TotallySeparatedSpace (sp4)) fact346 fact347 h733
  exact h726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(DiscreteTopology (sp4)) := by
  have h736 : ((DiscreteTopology (sp4)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp4)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Unit))
  have h735 : ¬(DiscreteTopology (sp4)) := propLogic89 (DiscreteTopology (sp4)) (DiscreteTopology (sp7)) (DiscreteTopology Unit) fact81 h736
  exact h735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := by
  have h737 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (¬(PreconnectedSpace (sp4))) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp4))
  have h734 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := propLogic91 (PreconnectedSpace (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact346 fact349 h737
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h739 : (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h738 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) fact72 Shared01.fact204 h739
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h741 : ((TopologyByExample.OpenOrbitsSpace (sp4)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp4)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h740 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic85 (TopologyByExample.OpenOrbitsSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace Unit) fact73 Shared01.fact208 h741
  exact h740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := by
  have h743 : Nonempty (sp7) := condition131
  have h744 : Nonempty Unit := condition192
  have h745 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp4)))) := by
    clear * - h743 h744
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h743
    let : Nonempty Unit := h744
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp4))))
  have h742 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := propLogic106 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact198 Shared01.fact205 fact309 h745
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h747 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h746 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact82 h747
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h749 : (((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h748 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic162 (Countable (sp7)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp7)) (DiscreteTopology Unit) (SecondCountableTopology (sp7)) (SecondCountableTopology Unit) fact146 Shared01.fact210 fact62 fact81 h749
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(CompletelyRegularSpace (sp4)) := by
  have h752 : ((CompletelyRegularSpace (sp4)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp4)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Unit))
  have h751 : ¬(CompletelyRegularSpace (sp4)) := propLogic89 (CompletelyRegularSpace (sp4)) (CompletelyRegularSpace (sp7)) (CompletelyRegularSpace Unit) fact149 h752
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h753 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (CompletelyRegularSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp4))
  have h750 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (CompletelyRegularSpace (sp4)) fact356 h753
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : T1Space (sp4) := by
  have h755 : ((T1Space (sp4)) ↔ (T1Space (sp7)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp4)) ↔ (T1Space (sp7)) ∧ (T1Space Unit))
  have h754 : T1Space (sp4) := propLogic85 (T1Space (sp4)) (T1Space (sp7)) (T1Space Unit) fact79 Shared01.fact215 h755
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(T2Space (sp4)) := by
  have h757 : ((T2Space (sp4)) ↔ (T2Space (sp7)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp4)) ↔ (T2Space (sp7)) ∧ (T2Space Unit))
  have h756 : ¬(T2Space (sp4)) := propLogic89 (T2Space (sp4)) (T2Space (sp7)) (T2Space Unit) fact86 h757
  exact h756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(CompactSpace (sp4)) := by
  have h759 : ((CompactSpace (sp4)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp4)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Unit))
  have h758 : ¬(CompactSpace (sp4)) := propLogic89 (CompactSpace (sp4)) (CompactSpace (sp7)) (CompactSpace Unit) fact89 h759
  exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h761 : ((TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h760 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp4)) (TopologicalSpace.MetrizableSpace (sp7)) (TopologicalSpace.MetrizableSpace Unit) fact92 h761
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(Finite (sp4)) := by
  have h763 : ((Finite (sp4)) ↔ (Finite (sp7)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp4)) ↔ (Finite (sp7)) ∧ (Finite Unit))
  have h762 : ¬(Finite (sp4)) := propLogic89 (Finite (sp4)) (Finite (sp7)) (Finite Unit) fact94 h763
  exact h762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : T0Space (sp4) := by
  have h765 : ((T0Space (sp4)) ↔ (T0Space (sp7)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp4)) ↔ (T0Space (sp7)) ∧ (T0Space Unit))
  have h764 : T0Space (sp4) := propLogic85 (T0Space (sp4)) (T0Space (sp7)) (T0Space Unit) fact80 Shared01.fact213 h765
  exact h764
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨fact0, fact2, fact5, fact8, fact1, Shared00.fact82, Shared00.fact91, Shared00.fact77, Shared00.fact76, fact9, Shared00.fact92, fact10, Shared00.fact93, fact6, Shared00.fact90, fact11, Shared00.fact83, Shared00.fact95, Shared00.fact81, fact13, fact15, fact7, fact16⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false fact0) (dec_false fact2) (dec_false fact5) (dec_false fact8) (dec_false fact1) (dec_false Shared00.fact82) (dec_true Shared00.fact91) (dec_true Shared00.fact77) (dec_true Shared00.fact76) (dec_false fact9) (dec_true Shared00.fact92) (dec_true fact10) (dec_false Shared00.fact93) (dec_true fact6) (dec_true Shared00.fact90) (dec_false fact11) (dec_true Shared00.fact83) (dec_false Shared00.fact95) (dec_false Shared00.fact81) (dec_true fact13) (dec_false fact15) (dec_false fact7) (dec_false fact16)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, Shared00.fact84, realises4⟩
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨Shared00.fact123, Shared00.fact115, Shared00.fact112, Shared00.fact102, Shared00.fact125, Shared00.fact104, Shared00.fact117, fact18, fact17, fact19, Shared00.fact118, Shared00.fact122, Shared00.fact119, Shared00.fact97, Shared00.fact100, fact20, Shared00.fact98, Shared00.fact120, Shared00.fact103, Shared00.fact111, Shared00.fact121, Shared00.fact101, Shared00.fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false Shared00.fact123) (dec_false Shared00.fact115) (dec_false Shared00.fact112) (dec_false Shared00.fact102) (dec_false Shared00.fact125) (dec_true Shared00.fact104) (dec_true Shared00.fact117) (dec_true fact18) (dec_true fact17) (dec_false fact19) (dec_true Shared00.fact118) (dec_true Shared00.fact122) (dec_false Shared00.fact119) (dec_true Shared00.fact97) (dec_false Shared00.fact100) (dec_false fact20) (dec_true Shared00.fact98) (dec_false Shared00.fact120) (dec_true Shared00.fact103) (dec_true Shared00.fact111) (dec_false Shared00.fact121) (dec_false Shared00.fact101) (dec_false Shared00.fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared00.fact99, realises24⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact21, fact22, fact23, fact24, fact25, fact26, fact28, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact39, fact41, fact30, fact42, fact43, fact44, fact45, fact46, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_true fact39) (dec_false fact41) (dec_false fact30) (dec_false fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact29, realises60⟩
-- 00110010011100001001000: cofinite-refinement-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) := ⟨fact57, fact60, fact66, fact64, fact67, fact68, fact63, fact69, fact70, fact65, fact72, fact73, fact78, fact82, fact83, fact87, fact79, fact86, fact89, fact91, fact92, fact81, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) = (fun i ↦ (593484 : Nat).testBit i.val) :=
  Core.mk_realises 593484 (dec_false fact57) (dec_false fact60) (dec_true fact66) (dec_true fact64) (dec_false fact67) (dec_false fact68) (dec_true fact63) (dec_false fact69) (dec_false fact70) (dec_true fact65) (dec_true fact72) (dec_true fact73) (dec_false fact78) (dec_false fact82) (dec_false fact83) (dec_false fact87) (dec_true fact79) (dec_false fact86) (dec_false fact89) (dec_true fact91) (dec_false fact92) (dec_false fact81) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593484 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X), inferInstance, fact80, realises75⟩
-- 00000000000010000001000: closed-extension(countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact95, fact96, fact97, fact98, fact99, fact100, fact102, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact114, fact104, fact113, fact115, fact117, fact118, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact104) (dec_false fact113) (dec_false fact115) (dec_true fact117) (dec_false fact118) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact103, realises86⟩
-- 00000000001000001000000: sum(closed-annulus, cofinite-refinement-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := ⟨fact122, fact123, fact124, fact125, fact126, fact127, fact132, fact133, fact136, fact138, fact139, fact140, fact141, fact142, fact147, fact151, fact152, fact153, fact154, fact134, fact155, fact137, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) = (fun i ↦ (66560 : Nat).testBit i.val) :=
  Core.mk_realises 66560 (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact147) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact134) (dec_false fact155) (dec_false fact137) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (66560 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)), inferInstance, fact157, realises93⟩
-- 00000000001101101000000: sum(baire-metric-c, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact165, fact166, fact169, fact171, fact172, fact173, fact174, fact175, fact176, fact178, fact179, fact180, fact181, fact167, fact182, fact170, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (93184 : Nat).testBit i.val) :=
  Core.mk_realises 93184 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact166) (dec_false fact169) (dec_false fact171) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_true fact175) (dec_true fact176) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact167) (dec_false fact182) (dec_false fact170) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93184 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact184, realises112⟩
-- 00000000001111101000000: sum(cocountable-reals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) := ⟨fact185, fact186, fact187, fact188, fact189, fact190, fact193, fact194, fact197, fact199, fact200, fact201, fact203, fact204, fact205, fact207, fact208, fact209, fact210, fact195, fact211, fact198, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)) = (fun i ↦ (97280 : Nat).testBit i.val) :=
  Core.mk_realises 97280 (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact195) (dec_false fact211) (dec_false fact198) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (97280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)), inferInstance, fact213, realises117⟩
-- 00000100000010000010000: sum(sierpinski-cube, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact218, fact219, fact220, fact221, fact222, fact225, fact226, fact229, fact233, fact236, fact237, fact239, fact240, fact242, fact244, fact246, fact228, fact247, fact248, fact231, fact249, fact235, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (266272 : Nat).testBit i.val) :=
  Core.mk_realises 266272 (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact225) (dec_false fact226) (dec_false fact229) (dec_false fact233) (dec_false fact236) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact228) (dec_false fact247) (dec_true fact248) (dec_false fact231) (dec_false fact249) (dec_false fact235) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, fact227, realises127⟩
-- 00000100001101001000000: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact252, fact253, fact254, fact255, fact256, fact259, fact260, fact261, fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact274, fact275, fact276, fact277, fact263, fact278, fact266, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (76832 : Nat).testBit i.val) :=
  Core.mk_realises 76832 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact265) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact263) (dec_false fact278) (dec_false fact266) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact280, realises155⟩
-- 00000100001111001010000: sum(cofinite-naturals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Unit)))) := ⟨fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact291, fact293, fact294, fact295, fact296, fact297, fact298, fact300, fact301, fact302, fact303, fact289, fact304, fact292, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Unit)) = (fun i ↦ (343072 : Nat).testBit i.val) :=
  Core.mk_realises 343072 (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact291) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_false fact298) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact289) (dec_false fact304) (dec_false fact292) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (343072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Unit)), inferInstance, fact306, realises160⟩
-- 00110000001100001000000: sum(cofinite-refinement-gap-grid, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) := ⟨fact307, fact308, fact311, fact312, fact313, fact314, fact317, fact318, fact322, fact324, fact325, fact326, fact327, fact328, fact329, fact331, fact332, fact333, fact334, fact319, fact335, fact323, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)) = (fun i ↦ (68620 : Nat).testBit i.val) :=
  Core.mk_realises 68620 (dec_false fact307) (dec_false fact308) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact317) (dec_false fact318) (dec_false fact322) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact319) (dec_false fact335) (dec_false fact323) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68620 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)), inferInstance, fact337, realises171⟩
-- 00110000001110001000000: sum(cofinite-refinement-gap-grid, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) := ⟨fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact348, fact350, fact351, fact352, fact353, fact354, fact355, fact357, fact358, fact359, fact360, fact346, fact361, fact349, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)) = (fun i ↦ (72716 : Nat).testBit i.val) :=
  Core.mk_realises 72716 (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact348) (dec_false fact350) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact346) (dec_false fact361) (dec_false fact349) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)), inferInstance, fact363, realises173⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
