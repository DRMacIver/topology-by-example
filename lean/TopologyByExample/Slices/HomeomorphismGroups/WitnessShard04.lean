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
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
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
private noncomputable abbrev sp8 := (ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)
private noncomputable abbrev sp9 := (TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)
private noncomputable abbrev sp10 := (CofiniteTopology ℕ) ⊕ (Unit)
private theorem fact0 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem fact1 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact2 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic60 _ _ _ Shared01.fact106 Shared01.fact113 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ Shared01.fact100 Shared01.fact119 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact5 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic3 _ _ Shared03.fact135 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic3 _ _ Shared03.fact128 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic3 _ _ Shared03.fact126 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact8 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic3 _ _ Shared03.fact110 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic3 _ _ Shared03.fact127 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact10 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic3 _ _ Shared03.fact108 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h23 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h23
  have h22 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h23
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h22
private theorem fact12 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h24 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact13 : T0Space (sp5) :=
  propLogic4 _ _ Shared03.fact107 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact14 : ¬(T1Space (sp5)) :=
  have _h30 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ _ fact13 fact14 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic4 _ _ Shared03.fact129 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact19 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h40 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact20 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact21 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact19 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact22 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic3 _ _ Shared03.fact122 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact23 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ fact22 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact24 : ¬(CompletelyRegularSpace (sp5)) :=
  have _h52 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact24 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact26 : ¬(T2Space (sp5)) :=
  have _h56 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact27 : CompactSpace (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact28 : PreconnectedSpace (sp5) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact29 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h63 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact30 : ¬(DiscreteTopology (sp5)) :=
  have _h66 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact31 : ¬(Finite (sp5)) :=
  propLogic3 _ _ Shared03.fact115 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact32 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := by
  have h75 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h74 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := propLogic14 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact32 h75
  exact h74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h76 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h73 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact33 h76
  exact h73
private theorem fact35 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.abelian
private theorem fact36 : T0Space TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.t0Space
private theorem fact37 : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.not_t1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := by
  have h78 : (R0Space TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h77 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := propLogic45 (R0Space TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact36 fact37 h78
  exact h77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h79 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h72 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := propLogic148 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) fact34 fact35 fact38 h79
  exact h72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h80 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.rigid-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X)
  have h71 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact39 h80
  exact h71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.RigidSpace (sp7)) := by
  have h81 : (((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X)))
  have h70 : ¬(TopologyByExample.RigidSpace (sp7)) := propLogic25 (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact40 h81
  exact h70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h85 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h84 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic60 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact34 fact38 h85
  exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h86 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)
  have h83 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic13 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact42 h86
  exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := by
  have h87 : (((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h82 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := propLogic25 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact43 h87
  exact h82
private theorem fact45 : Countable TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : Countable (sp7) := by
  have h90 : ((Countable (sp7)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-countable» (X := X) : (Countable (sp7)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X))
  have h89 : Countable (sp7) := propLogic33 (Countable (sp7)) (Countable TopologyByExample.Spaces.GapGrid.X) fact45 h90
  exact h89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : TopologyByExample.HomogeneousSpace (sp7) := by
  have h93 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp7))
  have h92 : TopologyByExample.HomogeneousSpace (sp7) := propLogic14 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact33 h93
  exact h92
private theorem fact48 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := TopologyByExample.Spaces.GapGrid.refined_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : TopologyByExample.UniquelyHomogeneousSpace (sp7) := by
  have h94 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.UniquelyHomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace (sp7))
  have h91 : TopologyByExample.UniquelyHomogeneousSpace (sp7) := propLogic48 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact47 fact48 h94
  exact h91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : TopologyByExample.CountableHomeomorphismGroup (sp7) := by
  have h95 : (Countable (sp7)) → (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp7))
  have h88 : TopologyByExample.CountableHomeomorphismGroup (sp7) := propLogic28 (Countable (sp7)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact46 fact49 h95
  exact h88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
  have h97 : (((TopologyByExample.TorsionHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h96 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) := propLogic25 (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact42 h97
  exact h96
private theorem fact52 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) := TopologyByExample.Spaces.GapGrid.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := by
  have h99 : (TopologyByExample.BihomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp7))
  have h98 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact48 fact51 h99
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := by
  have h101 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) → (TopologyByExample.BihomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp7) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp7))
  have h100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) fact53 h101
  exact h100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h104 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h103 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact33 h104
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := by
  have h105 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp7))
  have h102 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact55 h105
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : TopologyByExample.OpenOrbitsSpace (sp7) := by
  have h107 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace (sp7)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp7))
  have h106 : TopologyByExample.OpenOrbitsSpace (sp7) := propLogic14 (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact34 h107
  exact h106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h113 : (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h112 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := propLogic2 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact36 fact37 h113
  exact h112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h114 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h111 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := propLogic7 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact58 h114
  exact h111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
  have h115 : (Subsingleton TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := X) : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h110 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := propLogic7 (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact59 h115
  exact h110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := by
  have h116 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) → (Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.GapGrid.X)
  have h109 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact32 fact60 h116
  exact h109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := by
  have h117 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X)))
  have h108 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := propLogic25 (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) fact61 h117
  exact h108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : T1Space (sp7) := by
  have h121 : (((T1Space (sp7)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp7))))
  have h120 : T1Space (sp7) := propLogic26 (T1Space (sp7)) h121
  exact h120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : T0Space (sp7) := by
  have h122 : (T1Space (sp7)) → (T0Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : T1Space (sp7) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp7))
  have h119 : T0Space (sp7) := propLogic14 (T0Space (sp7)) (T1Space (sp7)) fact63 h122
  exact h119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(DiscreteTopology (sp7)) := by
  have h124 : (DiscreteTopology (sp7)) → (TopologyByExample.CompactOpenHomeoGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : DiscreteTopology (sp7) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp7))
  have h123 : ¬(DiscreteTopology (sp7)) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup (sp7)) (DiscreteTopology (sp7)) fact52 h124
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := by
  have h125 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (T0Space (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    let : T0Space (sp7) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h118 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (T0Space (sp7)) fact48 fact64 fact65 h125
  exact h118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := by
  have h127 : (Countable (sp7)) → (¬(DiscreteTopology (sp7))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)))
  have h126 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := propLogic49 (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) (DiscreteTopology (sp7)) fact46 fact65 h127
  exact h126
private theorem fact68 : PreirreducibleSpace (sp7) := TopologyByExample.Spaces.GapGrid.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(Subsingleton (sp7)) := by
  have h131 : ((Subsingleton (sp7)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp7)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X))
  have h130 : ¬(Subsingleton (sp7)) := propLogic31 (Subsingleton (sp7)) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact60 h131
  exact h130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(T2Space (sp7)) := by
  have h132 : (PreirreducibleSpace (sp7)) → (T2Space (sp7)) → (Subsingleton (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : PreirreducibleSpace (sp7) := h1
    let : T2Space (sp7) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (sp7))
  have h129 : ¬(T2Space (sp7)) := propLogic60 (PreirreducibleSpace (sp7)) (Subsingleton (sp7)) (T2Space (sp7)) fact68 fact69 h132
  exact h129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := by
  have h133 : (T0Space (sp7)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : T0Space (sp7) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp7))
  have h128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) (T0Space (sp7)) (T2Space (sp7)) fact64 fact70 h133
  exact h128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h136 : (CompactSpace TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h135 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic61 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact36 fact34 fact37 h136
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(CompactSpace (sp7)) := by
  have h137 : ((CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X))
  have h134 : ¬(CompactSpace (sp7)) := propLogic31 (CompactSpace (sp7)) (CompactSpace TopologyByExample.Spaces.GapGrid.X) fact72 h137
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : TopologyByExample.StronglyConnectedSpace (sp7) := by
  have h140 : (PreirreducibleSpace (sp7)) → (TopologyByExample.StronglyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : PreirreducibleSpace (sp7) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp7))
  have h139 : TopologyByExample.StronglyConnectedSpace (sp7) := propLogic1 (PreirreducibleSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact68 h140
  exact h139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : PreconnectedSpace (sp7) := by
  have h141 : (TopologyByExample.StronglyConnectedSpace (sp7)) → (PreconnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp7) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp7))
  have h138 : PreconnectedSpace (sp7) := propLogic14 (PreconnectedSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact74 h141
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := by
  have h143 : (TopologicalSpace.MetrizableSpace (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp7) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp7))
  have h142 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := propLogic13 (TopologicalSpace.MetrizableSpace (sp7)) (T2Space (sp7)) fact70 h143
  exact h142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := by
  have h146 : (Finite TopologyByExample.Spaces.GapGrid.X) → (CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h145 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := propLogic7 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact72 h146
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(Finite (sp7)) := by
  have h147 : ((Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X))
  have h144 : ¬(Finite (sp7)) := propLogic31 (Finite (sp7)) (Finite TopologyByExample.Spaces.GapGrid.X) fact77 h147
  exact h144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h149 : (((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace Bool)))
  have h148 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic92 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp7)) fact41 h149
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h151 : (((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)))
  have h150 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic92 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) fact44 h151
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) := by
  have h154 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.HasIsolatedPoint (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    let : TopologyByExample.HasIsolatedPoint (sp7) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h153 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) := propLogic34 (DiscreteTopology (sp7)) (TopologyByExample.HasIsolatedPoint (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) fact47 fact65 h154
  exact h153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty (sp7) := by
  have h155 : Nonempty (sp7) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty Bool := by
  have h158 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h158
  have h157 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h158
    exact (inferInstance))
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : TopologyByExample.CountableHomeomorphismGroup (sp3) := by
  have h156 : Nonempty (sp7) := condition82
  have h159 : Nonempty Bool := condition83
  have h160 : (((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * - h156 h159
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h156
    let : Nonempty Bool := h159
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h152 : TopologyByExample.CountableHomeomorphismGroup (sp3) := propLogic126 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp7)) Shared03.fact35 fact50 Shared02.fact62 fact81 h160
  exact h152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h162 : Nonempty (sp7) := condition82
  have h163 : Nonempty Bool := condition83
  have h164 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp3)))) := by
    clear * - h162 h163
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h162
    let : Nonempty Bool := h163
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp3))))
  have h161 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic126 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp7)) Shared03.fact35 fact48 Shared02.fact49 fact81 h164
  exact h161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h166 : (((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)))
  have h165 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic92 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact51 h166
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h168 : (((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup Bool)))
  have h167 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic92 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact52 h168
  exact h167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : LocallyConnectedSpace (sp7) := by
  have h172 : (PreirreducibleSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : PreirreducibleSpace (sp7) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (sp7))
  have h171 : LocallyConnectedSpace (sp7) := propLogic1 (PreirreducibleSpace (sp7)) (LocallyConnectedSpace (sp7)) fact68 h172
  exact h171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TotallyDisconnectedSpace (sp7)) := by
  have h173 : (LocallyConnectedSpace (sp7)) → (TotallyDisconnectedSpace (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : LocallyConnectedSpace (sp7) := h1
    let : TotallyDisconnectedSpace (sp7) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h170 : ¬(TotallyDisconnectedSpace (sp7)) := propLogic42 (DiscreteTopology (sp7)) (LocallyConnectedSpace (sp7)) (TotallyDisconnectedSpace (sp7)) fact88 fact65 h173
  exact h170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h174 : Nonempty (sp7) := condition82
  have h175 : Nonempty Bool := condition83
  have h176 : (((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace (sp7)))) := by
    clear * - h174 h175
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h174
    let : Nonempty Bool := h175
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace (sp7))))
  have h169 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic150 (TopologyByExample.HomogeneousSpace (sp3)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp7)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp7)) fact89 Shared03.fact76 h176
  exact h169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h178 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp3))
  have h177 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) fact90 h178
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(PreconnectedSpace (sp3)) := by
  have h181 : Nonempty (sp7) := condition82
  have h182 : Nonempty Bool := condition83
  have h183 : (((PreconnectedSpace (sp3)) → False)) := by
    clear * - h181 h182
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h181
    let : Nonempty Bool := h182
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp3)) → False))
  have h180 : ¬(PreconnectedSpace (sp3)) := propLogic83 (PreconnectedSpace (sp3)) h183
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TotallySeparatedSpace (sp7)) := by
  have h186 : (TotallySeparatedSpace (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TotallySeparatedSpace (sp7) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (sp7))
  have h185 : ¬(TotallySeparatedSpace (sp7)) := propLogic7 (T2Space (sp7)) (TotallySeparatedSpace (sp7)) fact70 h186
  exact h185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TotallySeparatedSpace (sp3)) := by
  have h187 : ((TotallySeparatedSpace (sp3)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp3)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Bool))
  have h184 : ¬(TotallySeparatedSpace (sp3)) := propLogic94 (TotallySeparatedSpace (sp3)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp7)) fact93 h187
  exact h184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h188 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (¬(PreconnectedSpace (sp3))) → (TotallySeparatedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp3))
  have h179 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic85 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) (TotallySeparatedSpace (sp3)) fact92 fact94 h188
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(DiscreteTopology (sp3)) := by
  have h191 : ((DiscreteTopology (sp3)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp3)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Bool))
  have h190 : ¬(DiscreteTopology (sp3)) := propLogic94 (DiscreteTopology (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp7)) fact65 h191
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h192 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (¬(PreconnectedSpace (sp3))) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp3))
  have h189 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic79 (PreconnectedSpace (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact92 fact96 h192
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h194 : (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h193 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic38 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) fact56 Shared02.fact64 h194
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h196 : ((TopologyByExample.OpenOrbitsSpace (sp3)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp3)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Bool))
  have h195 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp7)) fact57 Shared02.fact70 h196
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h198 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool)))
  have h197 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic106 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) fact62 Shared03.fact57 h198
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : T0Space (sp3) := by
  have h201 : ((T0Space (sp3)) ↔ (T0Space (sp7)) ∧ (T0Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp3)) ↔ (T0Space (sp7)) ∧ (T0Space Bool))
  have h200 : T0Space (sp3) := propLogic95 (T0Space (sp3)) (T0Space Bool) (T0Space (sp7)) fact64 Shared03.fact37 h201
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h202 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h199 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact85 fact101 fact96 h202
  exact h199
private theorem fact103 : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h207 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h206 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic1 (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact103 h207
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : FirstCountableTopology (sp7) := by
  have h208 : (((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp7)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-first-countable» (X := X) : ((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp7))))
  have h205 : FirstCountableTopology (sp7) := propLogic151 (Countable TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology (sp7)) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact45 fact104 h208
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : SecondCountableTopology (sp7) := by
  have h209 : (Countable (sp7)) → (FirstCountableTopology (sp7)) → (SecondCountableTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    let : FirstCountableTopology (sp7) := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology (sp7))
  have h204 : SecondCountableTopology (sp7) := propLogic36 (Countable (sp7)) (FirstCountableTopology (sp7)) (SecondCountableTopology (sp7)) fact46 fact105 h209
  exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h210 : (((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable Bool) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable Bool) → (DiscreteTopology Bool)))
  have h203 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic152 (Countable Bool) (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp7)) (SecondCountableTopology Bool) (SecondCountableTopology (sp7)) fact106 Shared03.fact68 fact46 fact65 h210
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp7)) := by
  have h215 : (TopologyByExample.StronglyConnectedSpace (sp7)) → (TopologyByExample.FunctionallyHausdorffSpace (sp7)) → (Subsingleton (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (sp7) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (sp7) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (sp7))
  have h214 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp7)) := propLogic2 (TopologyByExample.FunctionallyHausdorffSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) (Subsingleton (sp7)) fact74 fact69 h215
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(CompletelyRegularSpace (sp7)) := by
  have h216 : (CompletelyRegularSpace (sp7)) → (T0Space (sp7)) → (TopologyByExample.FunctionallyHausdorffSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : CompletelyRegularSpace (sp7) := h1
    let : T0Space (sp7) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (sp7))
  have h213 : ¬(CompletelyRegularSpace (sp7)) := propLogic53 (CompletelyRegularSpace (sp7)) (TopologyByExample.FunctionallyHausdorffSpace (sp7)) (T0Space (sp7)) fact64 fact108 h216
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(CompletelyRegularSpace (sp3)) := by
  have h217 : ((CompletelyRegularSpace (sp3)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp3)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Bool))
  have h212 : ¬(CompletelyRegularSpace (sp3)) := propLogic94 (CompletelyRegularSpace (sp3)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp7)) fact109 h217
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h218 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (CompletelyRegularSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp3))
  have h211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (CompletelyRegularSpace (sp3)) fact110 h218
  exact h211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : T1Space (sp3) := by
  have h220 : ((T1Space (sp3)) ↔ (T1Space (sp7)) ∧ (T1Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp3)) ↔ (T1Space (sp7)) ∧ (T1Space Bool))
  have h219 : T1Space (sp3) := propLogic95 (T1Space (sp3)) (T1Space Bool) (T1Space (sp7)) fact63 Shared03.fact72 h220
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(T2Space (sp3)) := by
  have h222 : ((T2Space (sp3)) ↔ (T2Space (sp7)) ∧ (T2Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp3)) ↔ (T2Space (sp7)) ∧ (T2Space Bool))
  have h221 : ¬(T2Space (sp3)) := propLogic94 (T2Space (sp3)) (T2Space Bool) (T2Space (sp7)) fact70 h222
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(CompactSpace (sp3)) := by
  have h224 : ((CompactSpace (sp3)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp3)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Bool))
  have h223 : ¬(CompactSpace (sp3)) := propLogic94 (CompactSpace (sp3)) (CompactSpace Bool) (CompactSpace (sp7)) fact73 h224
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h226 : ((TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Bool))
  have h225 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic94 (TopologicalSpace.MetrizableSpace (sp3)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp7)) fact76 h226
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(Finite (sp3)) := by
  have h228 : ((Finite (sp3)) ↔ (Finite (sp7)) ∧ (Finite Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp3)) ↔ (Finite (sp7)) ∧ (Finite Bool))
  have h227 : ¬(Finite (sp3)) := propLogic94 (Finite (sp3)) (Finite Bool) (Finite (sp7)) fact78 h228
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h230 : (((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace Unit)))
  have h229 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic80 (TopologyByExample.RigidSpace (sp4)) (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace Unit) fact41 h230
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h232 : (((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h231 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic80 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact44 h232
  exact h231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty Unit := by
  have h235 : Nonempty Unit := inferInstance
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h234 : Nonempty (sp7) := condition82
  have h236 : Nonempty Unit := condition119
  have h237 : (((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp4)))) := by
    clear * - h234 h236
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h234
    let : Nonempty Unit := h236
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp4))))
  have h233 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic123 (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.CountableHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) Shared00.fact164 fact50 Shared00.fact166 fact81 h237
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := by
  have h239 : Nonempty (sp7) := condition82
  have h240 : Nonempty Unit := condition119
  have h241 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp4)))) := by
    clear * - h239 h240
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h239
    let : Nonempty Unit := h240
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp4))))
  have h238 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := propLogic123 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) Shared00.fact164 fact48 Shared00.fact158 fact81 h241
  exact h238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
  have h243 : (((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)))
  have h242 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := propLogic80 (TopologyByExample.TorsionHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup Unit) fact51 h243
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) := by
  have h245 : (((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup Unit)))
  have h244 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) := propLogic80 (TopologyByExample.CompactOpenHomeoGroup (sp4)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) (TopologyByExample.CompactOpenHomeoGroup Unit) fact52 h245
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := by
  have h247 : Nonempty (sp7) := condition82
  have h248 : Nonempty Unit := condition119
  have h249 : (((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace (sp7)))) := by
    clear * - h247 h248
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h247
    let : Nonempty Unit := h248
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace (sp7))))
  have h246 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := propLogic142 (TopologyByExample.HomogeneousSpace (sp4)) (LocallyCompactSpace (sp7)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp7)) (TotallyDisconnectedSpace Unit) fact89 Shared00.fact183 h249
  exact h246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h251 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h250 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact124 h251
  exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(PreconnectedSpace (sp4)) := by
  have h254 : Nonempty (sp7) := condition82
  have h255 : Nonempty Unit := condition119
  have h256 : (((PreconnectedSpace (sp4)) → False)) := by
    clear * - h254 h255
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h254
    let : Nonempty Unit := h255
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp4)) → False))
  have h253 : ¬(PreconnectedSpace (sp4)) := propLogic83 (PreconnectedSpace (sp4)) h256
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TotallySeparatedSpace (sp4)) := by
  have h258 : ((TotallySeparatedSpace (sp4)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp4)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Unit))
  have h257 : ¬(TotallySeparatedSpace (sp4)) := propLogic86 (TotallySeparatedSpace (sp4)) (TotallySeparatedSpace (sp7)) (TotallySeparatedSpace Unit) fact93 h258
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h259 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (¬(PreconnectedSpace (sp4))) → (TotallySeparatedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp4))
  have h252 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic85 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) (TotallySeparatedSpace (sp4)) fact126 fact127 h259
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(DiscreteTopology (sp4)) := by
  have h262 : ((DiscreteTopology (sp4)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp4)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Unit))
  have h261 : ¬(DiscreteTopology (sp4)) := propLogic86 (DiscreteTopology (sp4)) (DiscreteTopology (sp7)) (DiscreteTopology Unit) fact65 h262
  exact h261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := by
  have h263 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (¬(PreconnectedSpace (sp4))) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp4))
  have h260 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := propLogic79 (PreconnectedSpace (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact126 fact129 h263
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h265 : (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h264 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic29 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) fact56 Shared00.fact170 h265
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h267 : ((TopologyByExample.OpenOrbitsSpace (sp4)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp4)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h266 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic89 (TopologyByExample.OpenOrbitsSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace Unit) fact57 Shared00.fact174 h267
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := by
  have h269 : Nonempty (sp7) := condition82
  have h270 : Nonempty Unit := condition119
  have h271 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp4)))) := by
    clear * - h269 h270
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h269
    let : Nonempty Unit := h270
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp4))))
  have h268 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := propLogic97 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact164 Shared00.fact171 fact81 h271
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : T0Space (sp4) := by
  have h274 : ((T0Space (sp4)) ↔ (T0Space (sp7)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp4)) ↔ (T0Space (sp7)) ∧ (T0Space Unit))
  have h273 : T0Space (sp4) := propLogic89 (T0Space (sp4)) (T0Space (sp7)) (T0Space Unit) fact64 Shared00.fact179 h274
  exact h273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h275 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h272 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (T0Space (sp4)) fact121 fact134 fact129 h275
  exact h272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h277 : (((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h276 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic153 (Countable (sp7)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp7)) (DiscreteTopology Unit) (SecondCountableTopology (sp7)) (SecondCountableTopology Unit) fact106 Shared00.fact176 fact46 fact65 h277
  exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(CompletelyRegularSpace (sp4)) := by
  have h280 : ((CompletelyRegularSpace (sp4)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp4)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Unit))
  have h279 : ¬(CompletelyRegularSpace (sp4)) := propLogic86 (CompletelyRegularSpace (sp4)) (CompletelyRegularSpace (sp7)) (CompletelyRegularSpace Unit) fact109 h280
  exact h279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h281 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (CompletelyRegularSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp4))
  have h278 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (CompletelyRegularSpace (sp4)) fact137 h281
  exact h278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : T1Space (sp4) := by
  have h283 : ((T1Space (sp4)) ↔ (T1Space (sp7)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp4)) ↔ (T1Space (sp7)) ∧ (T1Space Unit))
  have h282 : T1Space (sp4) := propLogic89 (T1Space (sp4)) (T1Space (sp7)) (T1Space Unit) fact63 Shared00.fact181 h283
  exact h282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(T2Space (sp4)) := by
  have h285 : ((T2Space (sp4)) ↔ (T2Space (sp7)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp4)) ↔ (T2Space (sp7)) ∧ (T2Space Unit))
  have h284 : ¬(T2Space (sp4)) := propLogic86 (T2Space (sp4)) (T2Space (sp7)) (T2Space Unit) fact70 h285
  exact h284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(CompactSpace (sp4)) := by
  have h287 : ((CompactSpace (sp4)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp4)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Unit))
  have h286 : ¬(CompactSpace (sp4)) := propLogic86 (CompactSpace (sp4)) (CompactSpace (sp7)) (CompactSpace Unit) fact73 h287
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h289 : ((TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h288 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic86 (TopologicalSpace.MetrizableSpace (sp4)) (TopologicalSpace.MetrizableSpace (sp7)) (TopologicalSpace.MetrizableSpace Unit) fact76 h289
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(Finite (sp4)) := by
  have h291 : ((Finite (sp4)) ↔ (Finite (sp7)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp4)) ↔ (Finite (sp7)) ∧ (Finite Unit))
  have h290 : ¬(Finite (sp4)) := propLogic86 (Finite (sp4)) (Finite (sp7)) (Finite Unit) fact78 h291
  exact h290
private theorem fact144 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic31 _ _ Shared00.fact153 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact145 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic31 _ _ Shared00.fact150 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact146 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic31 _ _ Shared00.fact146 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact147 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic31 _ _ Shared00.fact135 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact148 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic31 _ _ Shared00.fact155 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact149 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic31 _ _ Shared00.fact141 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h305 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h305
private theorem fact151 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h306 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition150
  propLogic139 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact152 : T0Space (sp0) :=
  propLogic33 _ _ Shared00.fact154 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact153 : ¬(T1Space (sp0)) :=
  have _h312 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition150
  propLogic83 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact154 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact155 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact156 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact157 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic31 _ _ Shared00.fact151 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact158 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h322 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition150
  propLogic140 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact159 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact161 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h329 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition150
  propLogic83 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact162 : ¬(T2Space (sp0)) :=
  have _h333 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition150
  propLogic83 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact163 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ _ fact152 fact162 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact164 : ¬(CompactSpace (sp0)) :=
  propLogic31 _ _ Shared00.fact133 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact165 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact166 : PreconnectedSpace (sp0) :=
  propLogic14 _ _ fact165 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic13 _ _ fact162 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact168 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic31 _ _ Shared00.fact132 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact169 : ¬(DiscreteTopology (sp0)) :=
  propLogic13 _ _ fact168 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact170 : ¬(Finite (sp0)) :=
  propLogic31 _ _ Shared00.fact134 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h351 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition172 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h353 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h353
private theorem fact173 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h352 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h354 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact174 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  have _h357 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h358 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact175 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  have _h361 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h362 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact176 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  have _h365 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h366 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact177 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  have _h369 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h370 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact178 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  have _h373 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic154 _ _ _ _ Shared00.fact11 Shared02.fact48 Shared00.fact18 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact179 : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ Shared03.fact255 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact180 : TopologyByExample.HomogeneousSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact15 fact179 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact181 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic19 _ _ _ Shared03.fact263 Shared03.fact255 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact182 : TopologyByExample.BihomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic14 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact183 : TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact184 : TopologyByExample.BihomogeneousSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact4 fact183 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact185 : TotallySeparatedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ Shared03.fact263 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact186 : TotallySeparatedSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact51 fact185 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact187 : TopologyByExample.StronglyTwoHomogeneousSpace (sp8) :=
  propLogic19 _ _ _ fact186 fact180 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp8)))
private theorem fact188 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  have _h394 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h395 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic155 _ _ _ _ _ Shared00.fact15 Shared00.fact52 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact189 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic14 _ _ fact179 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact190 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact34 fact189 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact191 : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact192 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact40 fact191 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact193 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  have _h406 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h407 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic92 _ _ _ Shared00.fact36 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact194 : ZeroDimensionalSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ Shared03.fact262 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact195 : ZeroDimensionalSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact13 fact194 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact196 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic19 _ _ _ fact195 fact192 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp8)))
private theorem fact197 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h417 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic25 _ _ Shared00.fact25 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic9 _ _ fact197 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp8)) (h1 := h1))
private theorem fact199 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ Shared03.fact150 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact200 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact199 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact201 : FirstCountableTopology (sp8) :=
  propLogic38 _ _ _ fact200 Shared02.fact38 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact202 : T0Space (sp8) :=
  propLogic38 _ _ _ Shared00.fact44 Shared02.fact46 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact203 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h430 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h431 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic105 _ _ _ Shared02.fact42 («conditional_rule.product-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact204 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic156 _ _ _ _ fact201 fact202 fact203 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp8)))
private theorem fact205 : T1Space (sp8) :=
  propLogic38 _ _ _ Shared00.fact46 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact206 : T2Space (sp8) :=
  propLogic38 _ _ _ Shared00.fact11 Shared02.fact48 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact207 : ¬(CompactSpace (sp8)) :=
  have _h439 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h440 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact208 : ¬(PreconnectedSpace (sp8)) :=
  have _h443 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h444 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic94 _ _ _ Shared00.fact21 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact209 : ¬(DiscreteTopology (sp8)) :=
  have _h447 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic25 _ _ Shared00.fact28 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact210 : ¬(Finite (sp8)) :=
  have _h450 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h451 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition172
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact211 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact212 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact213 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact214 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact215 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact216 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic92 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact217 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h466 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h467 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic93 _ _ _ Shared00.fact38 Shared03.fact132 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact218 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ fact217 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact219 : ¬(PreconnectedSpace (sp6)) :=
  have _h473 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition171
  have _h474 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact220 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic105 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-separated» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact221 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact219 fact220 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact222 : ¬(DiscreteTopology (sp6)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact223 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact219 fact222 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact224 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact34 Shared03.fact129 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact225 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic95 _ _ _ Shared00.fact40 Shared03.fact134 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact226 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic106 _ _ _ Shared00.fact36 Shared03.fact130 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact227 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact42 Shared03.fact105 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact228 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact26 Shared03.fact124 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact229 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic105 _ _ _ Shared03.fact121 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact230 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact229 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact231 : T1Space (sp6) :=
  propLogic95 _ _ _ Shared00.fact46 Shared03.fact106 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact232 : ¬(T2Space (sp6)) :=
  propLogic105 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact233 : ¬(CompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact234 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic105 _ _ _ Shared03.fact133 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact235 : ¬(Finite (sp6)) :=
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact236 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared00.fact44 Shared03.fact107 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h510 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp7))))
  have h509 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic80 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (Circle × unitInterval)) (TopologyByExample.RigidSpace (sp7)) Shared01.fact81 h510
  exact h509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h512 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))))
  have h511 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic80 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) Shared01.fact71 h512
  exact h511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h514 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp7))))
  have h513 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic80 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) Shared01.fact66 h514
  exact h513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h516 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7))))
  have h515 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) Shared01.fact42 h516
  exact h515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h518 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))))
  have h517 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic80 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) Shared01.fact93 h518
  exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h520 : (((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))))
  have h519 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic81 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact52 h520
  exact h519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h523 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (sp7)))
  have h522 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic86 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) (TopologyByExample.OpenOrbitsSpace (sp7)) Shared01.fact79 h523
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h524 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h521 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact243 h524
  exact h521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h526 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h525 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact244 h526
  exact h525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition246 : Nonempty Circle := by
  have h530 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition247 : Nonempty unitInterval := by
  have h532 : Nonempty unitInterval := inferInstance
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition248 : Nonempty (Circle × unitInterval) := by
  have h531 : Nonempty Circle := condition246
  let : Nonempty Circle := h531
  have h533 : Nonempty unitInterval := condition247
  let : Nonempty unitInterval := h533
  have h529 : Nonempty (Circle × unitInterval) := inferInstance
  exact h529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(PreconnectedSpace (sp1)) := by
  have h534 : Nonempty (Circle × unitInterval) := condition248
  have h535 : Nonempty (sp7) := condition82
  have h536 : (((PreconnectedSpace (sp1)) → False)) := by
    clear * - h534 h535
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    let : Nonempty (Circle × unitInterval) := h534
    let : Nonempty (sp7) := h535
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp1)) → False))
  have h528 : ¬(PreconnectedSpace (sp1)) := propLogic83 (PreconnectedSpace (sp1)) h536
  exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TotallySeparatedSpace (sp1)) := by
  have h538 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (sp7)))
  have h537 : ¬(TotallySeparatedSpace (sp1)) := propLogic86 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (Circle × unitInterval)) (TotallySeparatedSpace (sp7)) Shared01.fact97 h538
  exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h539 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h527 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic85 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact249 fact250 h539
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(DiscreteTopology (sp1)) := by
  have h542 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (sp7)))
  have h541 : ¬(DiscreteTopology (sp1)) := propLogic86 (DiscreteTopology (sp1)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (sp7)) Shared01.fact67 h542
  exact h541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h543 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h540 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic79 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact249 fact252 h543
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h545 : (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h544 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic29 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) Shared01.fact72 fact56 h545
  exact h544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h547 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7))))
  have h546 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic88 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) Shared01.fact76 fact62 h547
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h549 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h548 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact243 h549
  exact h548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h551 : (((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp7)) → (DiscreteTopology (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp7)) → (DiscreteTopology (sp7))))
  have h550 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic157 (Countable (Circle × unitInterval)) (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (sp7)) (SecondCountableTopology (Circle × unitInterval)) (SecondCountableTopology (sp7)) Shared01.fact86 fact106 fact46 fact65 h551
  exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(CompletelyRegularSpace (sp1)) := by
  have h554 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (sp7)))
  have h553 : ¬(CompletelyRegularSpace (sp1)) := propLogic84 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (Circle × unitInterval)) (CompletelyRegularSpace (sp7)) fact109 h554
  exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h555 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h552 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact258 h555
  exact h552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : T1Space (sp1) := by
  have h557 : ((T1Space (sp1)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (sp7)))
  have h556 : T1Space (sp1) := propLogic89 (T1Space (sp1)) (T1Space (Circle × unitInterval)) (T1Space (sp7)) Shared01.fact92 fact63 h557
  exact h556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(T2Space (sp1)) := by
  have h559 : ((T2Space (sp1)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (sp7)))
  have h558 : ¬(T2Space (sp1)) := propLogic84 (T2Space (sp1)) (T2Space (Circle × unitInterval)) (T2Space (sp7)) fact70 h559
  exact h558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(CompactSpace (sp1)) := by
  have h561 : ((CompactSpace (sp1)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (sp7)))
  have h560 : ¬(CompactSpace (sp1)) := propLogic84 (CompactSpace (sp1)) (CompactSpace (Circle × unitInterval)) (CompactSpace (sp7)) fact73 h561
  exact h560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h563 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (sp7)))
  have h562 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic84 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) (TopologicalSpace.MetrizableSpace (sp7)) fact76 h563
  exact h562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(Finite (sp1)) := by
  have h565 : ((Finite (sp1)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (sp7)))
  have h564 : ¬(Finite (sp1)) := propLogic86 (Finite (sp1)) (Finite (Circle × unitInterval)) (Finite (sp7)) Shared01.fact69 h565
  exact h564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : T0Space (sp1) := by
  have h567 : ((T0Space (sp1)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (sp7)))
  have h566 : T0Space (sp1) := propLogic89 (T0Space (sp1)) (T0Space (Circle × unitInterval)) (T0Space (sp7)) Shared01.fact90 fact64 h567
  exact h566
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic80 _ _ _ Shared03.fact135 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact267 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared03.fact128 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact268 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared03.fact126 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact269 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared03.fact110 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact270 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared03.fact127 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact271 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  propLogic80 _ _ _ Shared03.fact108 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact272 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic42 _ _ _ Shared03.fact132 Shared03.fact109 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact273 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h583 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  have _h584 : Nonempty Unit := condition119
  propLogic142 _ _ _ _ _ fact272 Shared00.fact183 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact274 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic13 _ _ fact273 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact275 : ¬(PreconnectedSpace (sp9)) :=
  have _h590 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  have _h591 : Nonempty Unit := condition119
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact276 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact277 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic85 _ _ _ fact275 fact276 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact278 : ¬(DiscreteTopology (sp9)) :=
  propLogic86 _ _ _ Shared03.fact109 («conditional_rule.sum-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact279 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic79 _ _ _ fact275 fact278 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact280 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact129 Shared00.fact170 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact281 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact134 Shared00.fact174 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact282 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ Shared03.fact117 Shared03.fact122 (fun _ _ ↦ «conditional_rule.hyperconnected-isolated-point-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact283 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h607 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  have _h608 : Nonempty Unit := condition119
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 fact282 («conditional_rule.sum-nd-hfpp-right» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact284 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact105 Shared00.fact178 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact285 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic29 _ _ _ Shared03.fact124 Shared00.fact165 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact286 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact121 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact287 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic13 _ _ fact286 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact288 : T1Space (sp9) :=
  propLogic89 _ _ _ Shared03.fact106 Shared00.fact181 («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact289 : ¬(T2Space (sp9)) :=
  propLogic86 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact290 : ¬(CompactSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact291 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact133 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact292 : ¬(Finite (sp9)) :=
  propLogic86 _ _ _ Shared03.fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact293 : T0Space (sp9) :=
  propLogic89 _ _ _ Shared03.fact107 Shared00.fact179 («conditional_rule.sum-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact295 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact296 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact297 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact298 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nontrivial (CofiniteTopology ℕ) := by
  have h642 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h642
  have h641 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h642
    exact (inferInstance))
  exact h641
private theorem fact300 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  have _h643 : Nontrivial (CofiniteTopology ℕ) := condition299
  have _h644 : Nonempty Unit := condition119
  propLogic98 _ _ _ _ _ Shared01.fact112 Shared00.fact183 Shared01.fact105 Shared00.fact162 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h647 : Nontrivial (CofiniteTopology ℕ) := condition299
  have _h648 : Nonempty Unit := condition119
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 Shared00.fact183 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic13 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty (CofiniteTopology ℕ) := by
  have h655 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h655
  have h654 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h655
    exact (inferInstance))
  exact h654
private theorem fact304 : ¬(PreconnectedSpace (sp10)) :=
  have _h656 : Nonempty (CofiniteTopology ℕ) := condition303
  have _h657 : Nonempty Unit := condition119
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact305 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact306 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic85 _ _ _ fact304 fact305 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact307 : ¬(DiscreteTopology (sp10)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact308 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic79 _ _ _ fact304 fact307 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact309 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact117 Shared00.fact170 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact310 : TopologyByExample.OpenOrbitsSpace (sp10) :=
  propLogic89 _ _ _ Shared01.fact116 Shared00.fact174 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact311 : TopologyByExample.HomeomorphismFixedPointProperty (sp10) :=
  have _h671 : Nontrivial (CofiniteTopology ℕ) := condition299
  have _h672 : Nonempty Unit := condition119
  propLogic100 _ _ _ _ Shared01.fact112 Shared00.fact183 Shared00.fact171 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact312 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact98 Shared00.fact178 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact313 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic153 _ _ _ _ _ _ _ Shared01.fact107 Shared00.fact176 Shared01.fact106 Shared01.fact102 («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact314 : ¬(CompletelyRegularSpace (sp10)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic13 _ _ fact314 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp10)))
private theorem fact316 : T1Space (sp10) :=
  propLogic89 _ _ _ Shared01.fact99 Shared00.fact181 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact317 : ¬(T2Space (sp10)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact318 : CompactSpace (sp10) :=
  propLogic89 _ _ _ Shared01.fact104 Shared00.fact161 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact320 : ¬(Finite (sp10)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact321 : T0Space (sp10) :=
  propLogic89 _ _ _ Shared01.fact100 Shared00.fact179 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact322 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ Shared02.fact141 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact323 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ fact322 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic32 _ _ _ _ Shared02.fact125 Shared02.fact127 fact323 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact325 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic25 _ _ fact324 («conditional_rule.one-point-compactification-rigid» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact326 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic102 _ _ _ fact325 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact327 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact328 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared00.fact106 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact329 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared00.fact99 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact330 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared00.fact127 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition331 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h713 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h715 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h715
private theorem fact333 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h714 : Nontrivial TopologyByExample.SierpinskiCube := condition331
  have _h716 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition332
  propLogic103 _ _ _ _ _ Shared00.fact286 Shared00.fact128 Shared00.fact280 Shared00.fact103 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact334 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h719 : Nontrivial TopologyByExample.SierpinskiCube := condition331
  have _h720 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition332
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact286 Shared00.fact128 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact335 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact281 Shared00.fact124 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact336 : ¬(T1Space (sp2)) :=
  propLogic94 _ _ _ Shared00.fact282 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact337 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.SierpinskiCube := by
  have h730 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h730
private theorem fact339 : ¬(PreconnectedSpace (sp2)) :=
  have _h731 : Nonempty TopologyByExample.SierpinskiCube := condition338
  have _h732 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition332
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact340 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic94 _ _ _ Shared00.fact294 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact341 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact339 fact340 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact342 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic16 _ _ Shared02.fact128 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact343 : ¬(DiscreteTopology (sp2)) :=
  propLogic105 _ _ _ fact342 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact344 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact339 fact343 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact345 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h744 : Nontrivial TopologyByExample.SierpinskiCube := condition331
  have _h745 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition332
  propLogic108 _ _ _ _ Shared00.fact286 Shared00.fact128 Shared00.fact117 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact346 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic34 _ _ _ Shared00.fact116 fact342 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact347 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic105 _ _ _ fact346 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact348 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h752 : Nontrivial TopologyByExample.SierpinskiCube := condition331
  have _h753 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition332
  propLogic100 _ _ _ _ Shared00.fact286 Shared00.fact128 Shared00.fact291 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact349 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact350 : TopologicalSpace.SeparableSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared00.fact292 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact351 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h760 : Nontrivial TopologyByExample.SierpinskiCube := condition331
  have _h761 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition332
  propLogic158 _ _ _ _ _ _ _ _ _ _ _ fact350 Shared00.fact122 Shared00.fact286 Shared00.fact128 Shared00.fact290 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact352 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic94 _ _ _ Shared00.fact285 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact353 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact352 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact354 : ¬(T2Space (sp2)) :=
  propLogic94 _ _ _ Shared00.fact293 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact355 : CompactSpace (sp2) :=
  propLogic95 _ _ _ Shared00.fact279 Shared00.fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact356 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic105 _ _ _ Shared00.fact120 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact357 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic31 _ _ Shared02.fact129 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact358 : ¬(Finite (sp2)) :=
  propLogic105 _ _ _ fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨Shared01.fact121, Shared01.fact114, Shared01.fact113, Shared01.fact103, Shared01.fact123, Shared01.fact105, fact2, fact1, fact0, fact3, Shared01.fact117, Shared01.fact116, Shared01.fact118, Shared01.fact98, Shared01.fact101, fact4, Shared01.fact99, Shared01.fact119, Shared01.fact104, Shared01.fact112, Shared01.fact120, Shared01.fact102, Shared01.fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false Shared01.fact121) (dec_false Shared01.fact114) (dec_false Shared01.fact113) (dec_false Shared01.fact103) (dec_false Shared01.fact123) (dec_true Shared01.fact105) (dec_true fact2) (dec_true fact1) (dec_true fact0) (dec_false fact3) (dec_true Shared01.fact117) (dec_true Shared01.fact116) (dec_false Shared01.fact118) (dec_true Shared01.fact98) (dec_false Shared01.fact101) (dec_false fact4) (dec_true Shared01.fact99) (dec_false Shared01.fact119) (dec_true Shared01.fact104) (dec_true Shared01.fact112) (dec_false Shared01.fact120) (dec_false Shared01.fact102) (dec_false Shared01.fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared01.fact100, realises24⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact5, fact6, fact7, fact8, fact9, fact10, fact12, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact25, fact14, fact26, fact27, fact28, fact29, fact30, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_true fact20) (dec_false fact21) (dec_true fact23) (dec_false fact25) (dec_false fact14) (dec_false fact26) (dec_true fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact13, realises60⟩
-- 00110010011100001001000: cofinite-refinement-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) := ⟨fact41, fact44, fact50, fact48, fact51, fact52, fact47, fact53, fact54, fact49, fact56, fact57, fact62, fact66, fact67, fact71, fact63, fact70, fact73, fact75, fact76, fact65, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) = (fun i ↦ (593484 : Nat).testBit i.val) :=
  Core.mk_realises 593484 (dec_false fact41) (dec_false fact44) (dec_true fact50) (dec_true fact48) (dec_false fact51) (dec_false fact52) (dec_true fact47) (dec_false fact53) (dec_false fact54) (dec_true fact49) (dec_true fact56) (dec_true fact57) (dec_false fact62) (dec_false fact66) (dec_false fact67) (dec_false fact71) (dec_true fact63) (dec_false fact70) (dec_false fact73) (dec_true fact75) (dec_false fact76) (dec_false fact65) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593484 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X), inferInstance, fact64, realises75⟩
-- 00110000001100001000000: sum(cofinite-refinement-gap-grid, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) := ⟨fact79, fact80, fact84, fact85, fact86, fact87, fact90, fact91, fact95, fact97, fact98, fact99, fact100, fact102, fact107, fact111, fact112, fact113, fact114, fact92, fact115, fact96, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)) = (fun i ↦ (68620 : Nat).testBit i.val) :=
  Core.mk_realises 68620 (dec_false fact79) (dec_false fact80) (dec_true fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact90) (dec_false fact91) (dec_false fact95) (dec_false fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact102) (dec_false fact107) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact92) (dec_false fact115) (dec_false fact96) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68620 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)), inferInstance, fact101, realises90⟩
-- 00110000001110001000000: sum(cofinite-refinement-gap-grid, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) := ⟨fact117, fact118, fact120, fact121, fact122, fact123, fact124, fact125, fact128, fact130, fact131, fact132, fact133, fact135, fact136, fact138, fact139, fact140, fact141, fact126, fact142, fact129, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)) = (fun i ↦ (72716 : Nat).testBit i.val) :=
  Core.mk_realises 72716 (dec_false fact117) (dec_false fact118) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact128) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_true fact133) (dec_false fact135) (dec_false fact136) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact126) (dec_false fact142) (dec_false fact129) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)), inferInstance, fact134, realises91⟩
-- 00000000000010000001000: closed-extension(countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact144, fact145, fact146, fact147, fact148, fact149, fact151, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact163, fact153, fact162, fact164, fact166, fact167, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact153) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_false fact167) (dec_false fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact152, realises92⟩
-- 00000011101101101100000: product(baire-metric-c, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact180, fact184, fact187, fact188, fact190, fact192, fact193, fact196, fact198, fact204, fact205, fact206, fact207, fact208, fact203, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (224704 : Nat).testBit i.val) :=
  Core.mk_realises 224704 (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact180) (dec_true fact184) (dec_true fact187) (dec_false fact188) (dec_true fact190) (dec_true fact192) (dec_false fact193) (dec_true fact196) (dec_true fact198) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact203) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224704 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact202, realises106⟩
-- 00000000001101101000000: sum(baire-metric-c, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact221, fact223, fact224, fact225, fact226, fact227, fact228, fact230, fact231, fact232, fact233, fact219, fact234, fact222, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (93184 : Nat).testBit i.val) :=
  Core.mk_realises 93184 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact221) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact219) (dec_false fact234) (dec_false fact222) (dec_false fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93184 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact236, realises117⟩
-- 00000000001000001000000: sum(closed-annulus, cofinite-refinement-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact242, fact244, fact245, fact251, fact253, fact254, fact243, fact255, fact256, fact257, fact259, fact260, fact261, fact262, fact249, fact263, fact252, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) = (fun i ↦ (66560 : Nat).testBit i.val) :=
  Core.mk_realises 66560 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact251) (dec_false fact253) (dec_true fact254) (dec_false fact243) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact249) (dec_false fact263) (dec_false fact252) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (66560 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)), inferInstance, fact265, realises128⟩
-- 00000000001111101000000: sum(cocountable-reals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) := ⟨fact266, fact267, fact268, fact269, fact270, fact271, fact273, fact274, fact277, fact279, fact280, fact281, fact283, fact284, fact285, fact287, fact288, fact289, fact290, fact275, fact291, fact278, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)) = (fun i ↦ (97280 : Nat).testBit i.val) :=
  Core.mk_realises 97280 (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_false fact277) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact275) (dec_false fact291) (dec_false fact278) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (97280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)), inferInstance, fact293, realises133⟩
-- 00000100001111001010000: sum(cofinite-naturals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Unit)))) := ⟨fact294, fact295, fact296, fact297, fact298, fact300, fact301, fact302, fact306, fact308, fact309, fact310, fact311, fact312, fact313, fact315, fact316, fact317, fact318, fact304, fact319, fact307, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Unit)) = (fun i ↦ (343072 : Nat).testBit i.val) :=
  Core.mk_realises 343072 (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact306) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_true fact318) (dec_false fact304) (dec_false fact319) (dec_false fact307) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (343072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Unit)), inferInstance, fact321, realises144⟩
-- 00000100000010000010000: sum(sierpinski-cube, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact326, fact327, fact328, fact329, fact330, fact333, fact334, fact337, fact341, fact344, fact345, fact347, fact348, fact349, fact351, fact353, fact336, fact354, fact355, fact339, fact356, fact343, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (266272 : Nat).testBit i.val) :=
  Core.mk_realises 266272 (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact333) (dec_false fact334) (dec_false fact337) (dec_false fact341) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_false fact336) (dec_false fact354) (dec_true fact355) (dec_false fact339) (dec_false fact356) (dec_false fact343) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, fact335, realises182⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
