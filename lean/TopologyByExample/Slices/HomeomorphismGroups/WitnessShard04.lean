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
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact2 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic51 _ _ _ Shared02.fact44 Shared02.fact51 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic16 _ _ _ Shared02.fact38 Shared02.fact57 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact5 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic17 _ _ Shared03.fact95 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic17 _ _ Shared03.fact88 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic17 _ _ Shared03.fact85 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact8 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic17 _ _ Shared03.fact67 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic17 _ _ Shared03.fact87 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact10 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic17 _ _ Shared03.fact65 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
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
  propLogic141 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact13 : T0Space (sp5) :=
  propLogic18 _ _ Shared03.fact64 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact14 : ¬(T1Space (sp5)) :=
  have _h30 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic80 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic16 _ _ _ fact13 fact14 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic18 _ _ Shared03.fact89 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact19 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h40 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic142 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact20 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic73 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact21 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact22 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic17 _ _ Shared03.fact81 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact23 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic22 _ _ fact22 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact24 : ¬(CompletelyRegularSpace (sp5)) :=
  have _h52 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic80 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact26 : ¬(T2Space (sp5)) :=
  have _h56 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic80 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact27 : CompactSpace (sp5) :=
  propLogic73 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact28 : PreconnectedSpace (sp5) :=
  propLogic73 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact29 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h63 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic80 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact30 : ¬(DiscreteTopology (sp5)) :=
  have _h66 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic80 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact31 : ¬(Finite (sp5)) :=
  propLogic17 _ _ Shared03.fact86 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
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
  have h74 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact32 h75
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
  have h73 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact33 h76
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
  have h77 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := propLogic41 (R0Space TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact36 fact37 h78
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
  have h72 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := propLogic145 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) fact34 fact35 fact38 h79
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
  have h71 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact39 h80
  exact h71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.RigidSpace (sp7)) := by
  have h81 : (((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X)))
  have h70 : ¬(TopologyByExample.RigidSpace (sp7)) := propLogic72 (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact40 h81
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
  have h84 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic51 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact34 fact38 h85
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
  have h83 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact42 h86
  exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := by
  have h87 : (((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h82 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := propLogic72 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact43 h87
  exact h82
private theorem fact45 : Countable TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : Countable (sp7) := by
  have h90 : ((Countable (sp7)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-countable» (X := X) : (Countable (sp7)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X))
  have h89 : Countable (sp7) := propLogic60 (Countable (sp7)) (Countable TopologyByExample.Spaces.GapGrid.X) fact45 h90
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
  have h92 : TopologyByExample.HomogeneousSpace (sp7) := propLogic1 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact33 h93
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
  have h91 : TopologyByExample.UniquelyHomogeneousSpace (sp7) := propLogic34 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact47 fact48 h94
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
  have h88 : TopologyByExample.CountableHomeomorphismGroup (sp7) := propLogic11 (Countable (sp7)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact46 fact49 h95
  exact h88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
  have h97 : (((TopologyByExample.TorsionHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h96 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) := propLogic72 (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact42 h97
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
  have h98 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact48 fact51 h99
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
  have h100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) fact53 h101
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
  have h103 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact33 h104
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
  have h102 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact55 h105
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
  have h106 : TopologyByExample.OpenOrbitsSpace (sp7) := propLogic1 (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact34 h107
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
  have h112 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := propLogic16 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact36 fact37 h113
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
  have h111 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := propLogic4 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact58 h114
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
  have h110 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := propLogic4 (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact59 h115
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
  have h109 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact32 fact60 h116
  exact h109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := by
  have h117 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X)))
  have h108 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) fact61 h117
  exact h108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : T1Space (sp7) := by
  have h121 : (((T1Space (sp7)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp7))))
  have h120 : T1Space (sp7) := propLogic73 (T1Space (sp7)) h121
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
  have h119 : T0Space (sp7) := propLogic1 (T0Space (sp7)) (T1Space (sp7)) fact63 h122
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
  have h123 : ¬(DiscreteTopology (sp7)) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup (sp7)) (DiscreteTopology (sp7)) fact52 h124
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
  have h118 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (T0Space (sp7)) fact48 fact64 fact65 h125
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
  have h126 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := propLogic75 (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) (DiscreteTopology (sp7)) fact46 fact65 h127
  exact h126
private theorem fact68 : PreirreducibleSpace (sp7) := TopologyByExample.Spaces.GapGrid.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(Subsingleton (sp7)) := by
  have h131 : ((Subsingleton (sp7)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp7)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X))
  have h130 : ¬(Subsingleton (sp7)) := propLogic74 (Subsingleton (sp7)) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact60 h131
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
  have h129 : ¬(T2Space (sp7)) := propLogic51 (PreirreducibleSpace (sp7)) (Subsingleton (sp7)) (T2Space (sp7)) fact68 fact69 h132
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
  have h128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) (T0Space (sp7)) (T2Space (sp7)) fact64 fact70 h133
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
  have h135 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic66 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact36 fact34 fact37 h136
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(CompactSpace (sp7)) := by
  have h137 : ((CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X))
  have h134 : ¬(CompactSpace (sp7)) := propLogic74 (CompactSpace (sp7)) (CompactSpace TopologyByExample.Spaces.GapGrid.X) fact72 h137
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
  have h139 : TopologyByExample.StronglyConnectedSpace (sp7) := propLogic0 (PreirreducibleSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact68 h140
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
  have h138 : PreconnectedSpace (sp7) := propLogic1 (PreconnectedSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact74 h141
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
  have h142 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp7)) (T2Space (sp7)) fact70 h143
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
  have h145 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := propLogic4 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact72 h146
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(Finite (sp7)) := by
  have h147 : ((Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X))
  have h144 : ¬(Finite (sp7)) := propLogic74 (Finite (sp7)) (Finite TopologyByExample.Spaces.GapGrid.X) fact77 h147
  exact h144
private theorem fact79 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic74 _ _ Shared00.fact149 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact80 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic74 _ _ Shared00.fact146 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact81 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic74 _ _ Shared00.fact142 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact82 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic74 _ _ Shared00.fact131 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact83 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic74 _ _ Shared00.fact151 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact84 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic74 _ _ Shared00.fact137 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h161 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h161
private theorem fact86 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h162 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition85
  propLogic141 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact87 : T0Space (sp0) :=
  propLogic60 _ _ Shared00.fact150 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact88 : ¬(T1Space (sp0)) :=
  have _h168 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition85
  propLogic80 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact89 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact91 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact92 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic74 _ _ Shared00.fact147 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact93 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h178 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition85
  propLogic142 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact94 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic73 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact95 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact96 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h185 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition85
  propLogic80 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact97 : ¬(T2Space (sp0)) :=
  have _h189 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition85
  propLogic80 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact98 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact87 fact97 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact99 : ¬(CompactSpace (sp0)) :=
  propLogic74 _ _ Shared00.fact129 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact100 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic73 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact101 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact103 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic74 _ _ Shared00.fact128 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact104 : ¬(DiscreteTopology (sp0)) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact105 : ¬(Finite (sp0)) :=
  propLogic74 _ _ Shared00.fact130 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h207 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp7))))
  have h206 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic88 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (Circle × unitInterval)) (TopologyByExample.RigidSpace (sp7)) Shared03.fact45 h207
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h209 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))))
  have h208 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic88 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) Shared03.fact35 h209
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h211 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp7))))
  have h210 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic88 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) Shared03.fact30 h211
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h213 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7))))
  have h212 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic88 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) Shared03.fact6 h213
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h215 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))))
  have h214 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic88 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) Shared03.fact57 h215
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h217 : (((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))))
  have h216 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic78 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact52 h217
  exact h216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h220 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (sp7)))
  have h219 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic81 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) (TopologyByExample.OpenOrbitsSpace (sp7)) Shared03.fact43 h220
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h221 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h218 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact112 h221
  exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h223 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h222 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact113 h223
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition115 : Nonempty Circle := by
  have h227 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty unitInterval := by
  have h229 : Nonempty unitInterval := inferInstance
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty (Circle × unitInterval) := by
  have h228 : Nonempty Circle := condition115
  let : Nonempty Circle := h228
  have h230 : Nonempty unitInterval := condition116
  let : Nonempty unitInterval := h230
  have h226 : Nonempty (Circle × unitInterval) := inferInstance
  exact h226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty (sp7) := by
  have h232 : Nonempty (sp7) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(PreconnectedSpace (sp1)) := by
  have h231 : Nonempty (Circle × unitInterval) := condition117
  have h233 : Nonempty (sp7) := condition118
  have h234 : (((PreconnectedSpace (sp1)) → False)) := by
    clear * - h231 h233
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    let : Nonempty (Circle × unitInterval) := h231
    let : Nonempty (sp7) := h233
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp1)) → False))
  have h225 : ¬(PreconnectedSpace (sp1)) := propLogic80 (PreconnectedSpace (sp1)) h234
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(TotallySeparatedSpace (sp1)) := by
  have h236 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (sp7)))
  have h235 : ¬(TotallySeparatedSpace (sp1)) := propLogic81 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (Circle × unitInterval)) (TotallySeparatedSpace (sp7)) Shared03.fact61 h236
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h237 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h224 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic82 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact119 fact120 h237
  exact h224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(DiscreteTopology (sp1)) := by
  have h240 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (sp7)))
  have h239 : ¬(DiscreteTopology (sp1)) := propLogic81 (DiscreteTopology (sp1)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (sp7)) Shared03.fact31 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h241 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h238 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic84 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact119 fact122 h241
  exact h238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h243 : (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h242 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic38 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) Shared03.fact36 fact56 h243
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h245 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7))))
  have h244 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic92 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) Shared03.fact40 fact62 h245
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h247 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h246 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact112 h247
  exact h246
private theorem fact127 : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h252 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h251 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic0 (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact127 h252
  exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : FirstCountableTopology (sp7) := by
  have h253 : (((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp7)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-first-countable» (X := X) : ((FirstCountableTopology (sp7)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp7))))
  have h250 : FirstCountableTopology (sp7) := propLogic147 (Countable TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology (sp7)) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact45 fact128 h253
  exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : SecondCountableTopology (sp7) := by
  have h254 : (Countable (sp7)) → (FirstCountableTopology (sp7)) → (SecondCountableTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    let : FirstCountableTopology (sp7) := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology (sp7))
  have h249 : SecondCountableTopology (sp7) := propLogic37 (Countable (sp7)) (FirstCountableTopology (sp7)) (SecondCountableTopology (sp7)) fact46 fact129 h254
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h255 : (((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp7)) → (DiscreteTopology (sp7)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (sp7)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp7)) → (DiscreteTopology (sp7))))
  have h248 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic148 (Countable (Circle × unitInterval)) (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (sp7)) (SecondCountableTopology (Circle × unitInterval)) (SecondCountableTopology (sp7)) Shared03.fact50 fact130 fact46 fact65 h255
  exact h248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp7)) := by
  have h260 : (TopologyByExample.StronglyConnectedSpace (sp7)) → (TopologyByExample.FunctionallyHausdorffSpace (sp7)) → (Subsingleton (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (sp7) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (sp7) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (sp7))
  have h259 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp7)) := propLogic16 (TopologyByExample.FunctionallyHausdorffSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) (Subsingleton (sp7)) fact74 fact69 h260
  exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(CompletelyRegularSpace (sp7)) := by
  have h261 : (CompletelyRegularSpace (sp7)) → (T0Space (sp7)) → (TopologyByExample.FunctionallyHausdorffSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : CompletelyRegularSpace (sp7) := h1
    let : T0Space (sp7) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (sp7))
  have h258 : ¬(CompletelyRegularSpace (sp7)) := propLogic3 (CompletelyRegularSpace (sp7)) (TopologyByExample.FunctionallyHausdorffSpace (sp7)) (T0Space (sp7)) fact64 fact132 h261
  exact h258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(CompletelyRegularSpace (sp1)) := by
  have h262 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (sp7)))
  have h257 : ¬(CompletelyRegularSpace (sp1)) := propLogic83 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (Circle × unitInterval)) (CompletelyRegularSpace (sp7)) fact133 h262
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h263 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h256 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact134 h263
  exact h256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : T1Space (sp1) := by
  have h265 : ((T1Space (sp1)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (sp7)))
  have h264 : T1Space (sp1) := propLogic87 (T1Space (sp1)) (T1Space (Circle × unitInterval)) (T1Space (sp7)) Shared03.fact56 fact63 h265
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(T2Space (sp1)) := by
  have h267 : ((T2Space (sp1)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (sp7)))
  have h266 : ¬(T2Space (sp1)) := propLogic83 (T2Space (sp1)) (T2Space (Circle × unitInterval)) (T2Space (sp7)) fact70 h267
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(CompactSpace (sp1)) := by
  have h269 : ((CompactSpace (sp1)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (sp7)))
  have h268 : ¬(CompactSpace (sp1)) := propLogic83 (CompactSpace (sp1)) (CompactSpace (Circle × unitInterval)) (CompactSpace (sp7)) fact73 h269
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h271 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (sp7)))
  have h270 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic83 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) (TopologicalSpace.MetrizableSpace (sp7)) fact76 h271
  exact h270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(Finite (sp1)) := by
  have h273 : ((Finite (sp1)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (sp7)))
  have h272 : ¬(Finite (sp1)) := propLogic81 (Finite (sp1)) (Finite (Circle × unitInterval)) (Finite (sp7)) Shared03.fact33 h273
  exact h272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : T0Space (sp1) := by
  have h275 : ((T0Space (sp1)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (sp7))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := sp7
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (sp7)))
  have h274 : T0Space (sp1) := propLogic87 (T0Space (sp1)) (T0Space (Circle × unitInterval)) (T0Space (sp7)) Shared03.fact54 fact64 h275
  exact h274
private theorem fact142 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic94 _ _ _ Shared00.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact143 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared00.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact144 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared00.fact61 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact145 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared00.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact146 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared00.fact81 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact147 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic94 _ _ _ Shared00.fact52 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h289 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h289
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h290 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h291 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic95 _ _ _ Shared00.fact72 Shared03.fact92 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact151 : ¬(PreconnectedSpace (sp6)) :=
  have _h297 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h298 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact96 («conditional_rule.sum-totally-separated» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact153 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact151 fact152 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact154 : ¬(DiscreteTopology (sp6)) :=
  propLogic96 _ _ _ Shared00.fact62 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact155 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact151 fact154 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact156 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic39 _ _ _ Shared00.fact68 Shared03.fact89 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact157 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic97 _ _ _ Shared00.fact74 Shared03.fact94 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact158 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic105 _ _ _ Shared00.fact70 Shared03.fact90 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact159 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic39 _ _ _ Shared00.fact76 Shared03.fact62 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact160 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic39 _ _ _ Shared00.fact60 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact161 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact80 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact162 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact163 : T1Space (sp6) :=
  propLogic97 _ _ _ Shared00.fact80 Shared03.fact63 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact164 : ¬(T2Space (sp6)) :=
  propLogic103 _ _ _ Shared03.fact74 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact165 : ¬(CompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared00.fact42 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact93 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact167 : ¬(Finite (sp6)) :=
  propLogic96 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact168 : T0Space (sp6) :=
  propLogic97 _ _ _ Shared00.fact78 Shared03.fact64 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact169 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic88 _ _ _ Shared03.fact95 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact170 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact88 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact171 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact85 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact172 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact67 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact173 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact87 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact174 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact65 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact175 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic53 _ _ _ Shared03.fact92 Shared03.fact66 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition176 : Nonempty Unit := by
  have h349 : Nonempty Unit := inferInstance
  exact h349
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h348 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  have _h350 : Nonempty Unit := condition176
  propLogic144 _ _ _ _ _ fact175 Shared00.fact217 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact179 : ¬(PreconnectedSpace (sp9)) :=
  have _h356 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  have _h357 : Nonempty Unit := condition176
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact180 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact96 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact181 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic82 _ _ _ fact179 fact180 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact182 : ¬(DiscreteTopology (sp9)) :=
  propLogic81 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact183 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic84 _ _ _ fact179 fact182 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact184 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic38 _ _ _ Shared03.fact89 Shared00.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact185 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic87 _ _ _ Shared03.fact94 Shared00.fact208 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact186 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ Shared03.fact76 Shared03.fact81 (fun _ _ ↦ «conditional_rule.hyperconnected-isolated-point-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact187 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h373 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition11
  have _h374 : Nonempty Unit := condition176
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 fact186 («conditional_rule.sum-nd-hfpp-right» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact188 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) :=
  propLogic38 _ _ _ Shared03.fact62 Shared00.fact212 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact189 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic38 _ _ _ Shared03.fact83 Shared00.fact199 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact190 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact80 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact191 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact192 : T1Space (sp9) :=
  propLogic87 _ _ _ Shared03.fact63 Shared00.fact215 («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact193 : ¬(T2Space (sp9)) :=
  propLogic81 _ _ _ Shared03.fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact194 : ¬(CompactSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact195 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact93 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact196 : ¬(Finite (sp9)) :=
  propLogic81 _ _ _ Shared03.fact86 («conditional_rule.sum-finite» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
private theorem fact197 : T0Space (sp9) :=
  propLogic87 _ _ _ Shared03.fact64 Shared00.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h398 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h398
private theorem fact199 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h397 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h399 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic94 _ _ _ Shared00.fact75 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact200 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  have _h402 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h403 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic94 _ _ _ Shared00.fact67 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact201 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  have _h406 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h407 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic94 _ _ _ Shared00.fact61 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact202 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  have _h410 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h411 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic94 _ _ _ Shared00.fact35 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact203 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  have _h414 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h415 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic94 _ _ _ Shared00.fact81 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact204 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  have _h418 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic149 _ _ _ _ Shared00.fact45 Shared01.fact120 Shared00.fact52 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact205 : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ Shared02.fact220 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact206 : TopologyByExample.HomogeneousSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact49 fact205 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact207 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ _ Shared02.fact228 Shared02.fact220 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact208 : TopologyByExample.BihomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact209 : TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact210 : TopologyByExample.BihomogeneousSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact38 fact209 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact211 : TotallySeparatedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic18 _ _ Shared02.fact228 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact212 : TotallySeparatedSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact85 fact211 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact213 : TopologyByExample.StronglyTwoHomogeneousSpace (sp8) :=
  propLogic7 _ _ _ fact212 fact206 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp8)))
private theorem fact214 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  have _h439 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h440 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic150 _ _ _ _ _ Shared00.fact49 Shared00.fact86 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact215 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact216 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact68 fact215 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact217 : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact218 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact74 fact217 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact219 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  have _h451 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h452 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic94 _ _ _ Shared00.fact70 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact220 : ZeroDimensionalSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic18 _ _ Shared02.fact227 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact221 : ZeroDimensionalSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact47 fact220 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact222 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic7 _ _ _ fact221 fact218 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp8)))
private theorem fact223 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h462 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic72 _ _ Shared00.fact59 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact224 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic22 _ _ fact223 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp8)) (h1 := h1))
private theorem fact225 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ Shared00.fact43 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact226 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic18 _ _ fact225 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact227 : FirstCountableTopology (sp8) :=
  propLogic39 _ _ _ fact226 Shared01.fact110 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact228 : T0Space (sp8) :=
  propLogic39 _ _ _ Shared00.fact78 Shared01.fact118 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact229 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h475 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h476 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic103 _ _ _ Shared01.fact114 («conditional_rule.product-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact230 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic151 _ _ _ _ fact227 fact228 fact229 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp8)))
private theorem fact231 : T1Space (sp8) :=
  propLogic39 _ _ _ Shared00.fact80 Shared01.fact119 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact232 : T2Space (sp8) :=
  propLogic39 _ _ _ Shared00.fact45 Shared01.fact120 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact233 : ¬(CompactSpace (sp8)) :=
  have _h484 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h485 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic96 _ _ _ Shared00.fact42 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact234 : ¬(PreconnectedSpace (sp8)) :=
  have _h488 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h489 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic96 _ _ _ Shared00.fact55 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact235 : ¬(DiscreteTopology (sp8)) :=
  have _h492 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic72 _ _ Shared00.fact62 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact236 : ¬(Finite (sp8)) :=
  have _h495 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition148
  have _h496 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition198
  propLogic96 _ _ _ Shared00.fact66 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact237 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ Shared03.fact122 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact238 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic10 _ _ _ _ Shared03.fact97 Shared03.fact99 fact238 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact240 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ fact239 («conditional_rule.one-point-compactification-rigid» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact241 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic100 _ _ _ fact240 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact242 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared03.fact119 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact243 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared03.fact110 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact244 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared03.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact245 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared03.fact131 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition246 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h517 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition247 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h519 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h519
private theorem fact248 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h518 : Nontrivial TopologyByExample.SierpinskiCube := condition246
  have _h520 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition247
  propLogic101 _ _ _ _ _ Shared03.fact263 Shared03.fact132 Shared03.fact257 Shared03.fact107 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact249 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h523 : Nontrivial TopologyByExample.SierpinskiCube := condition246
  have _h524 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition247
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact263 Shared03.fact132 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact250 : T0Space (sp2) :=
  propLogic97 _ _ _ Shared03.fact258 Shared03.fact128 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact251 : ¬(T1Space (sp2)) :=
  propLogic96 _ _ _ Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact252 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition253 : Nonempty TopologyByExample.SierpinskiCube := by
  have h534 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h534
private theorem fact254 : ¬(PreconnectedSpace (sp2)) :=
  have _h535 : Nonempty TopologyByExample.SierpinskiCube := condition253
  have _h536 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition247
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact256 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic82 _ _ _ fact254 fact255 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact257 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic27 _ _ Shared03.fact100 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact258 : ¬(DiscreteTopology (sp2)) :=
  propLogic103 _ _ _ fact257 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact259 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ fact254 fact258 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact260 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h548 : Nontrivial TopologyByExample.SierpinskiCube := condition246
  have _h549 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition247
  propLogic85 _ _ _ _ Shared03.fact263 Shared03.fact132 Shared03.fact121 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact261 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ _ Shared03.fact120 fact257 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact262 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic103 _ _ _ fact261 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact263 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h556 : Nontrivial TopologyByExample.SierpinskiCube := condition246
  have _h557 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition247
  propLogic86 _ _ _ _ Shared03.fact263 Shared03.fact132 Shared03.fact268 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact264 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact265 : TopologicalSpace.SeparableSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared03.fact269 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h564 : Nontrivial TopologyByExample.SierpinskiCube := condition246
  have _h565 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition247
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ fact265 Shared03.fact126 Shared03.fact263 Shared03.fact132 Shared03.fact267 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact267 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic96 _ _ _ Shared03.fact262 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact269 : ¬(T2Space (sp2)) :=
  propLogic96 _ _ _ Shared03.fact270 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact270 : CompactSpace (sp2) :=
  propLogic97 _ _ _ Shared03.fact256 Shared03.fact104 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact271 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic103 _ _ _ Shared03.fact124 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact272 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic74 _ _ Shared03.fact101 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact273 : ¬(Finite (sp2)) :=
  propLogic103 _ _ _ fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact275 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact276 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact277 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact278 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition279 : Nontrivial (CofiniteTopology ℕ) := by
  have h593 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h593
  have h592 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h593
    exact (inferInstance))
  exact h592
private theorem fact280 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  have _h594 : Nontrivial (CofiniteTopology ℕ) := condition279
  have _h595 : Nonempty Unit := condition176
  propLogic106 _ _ _ _ _ Shared02.fact50 Shared00.fact217 Shared02.fact43 Shared00.fact196 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact281 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h598 : Nontrivial (CofiniteTopology ℕ) := condition279
  have _h599 : Nonempty Unit := condition176
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 Shared00.fact217 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact282 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition283 : Nonempty (CofiniteTopology ℕ) := by
  have h606 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h606
  have h605 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h606
    exact (inferInstance))
  exact h605
private theorem fact284 : ¬(PreconnectedSpace (sp10)) :=
  have _h607 : Nonempty (CofiniteTopology ℕ) := condition283
  have _h608 : Nonempty Unit := condition176
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact285 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact286 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic82 _ _ _ fact284 fact285 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact287 : ¬(DiscreteTopology (sp10)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact288 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic84 _ _ _ fact284 fact287 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact289 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic38 _ _ _ Shared02.fact55 Shared00.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact290 : TopologyByExample.OpenOrbitsSpace (sp10) :=
  propLogic87 _ _ _ Shared02.fact54 Shared00.fact208 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact291 : TopologyByExample.HomeomorphismFixedPointProperty (sp10) :=
  have _h622 : Nontrivial (CofiniteTopology ℕ) := condition279
  have _h623 : Nonempty Unit := condition176
  propLogic86 _ _ _ _ Shared02.fact50 Shared00.fact217 Shared00.fact205 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact292 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp10) :=
  propLogic38 _ _ _ Shared02.fact36 Shared00.fact212 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic153 _ _ _ _ _ _ _ Shared02.fact45 Shared00.fact210 Shared02.fact44 Shared02.fact40 («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact294 : ¬(CompletelyRegularSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp10)))
private theorem fact296 : T1Space (sp10) :=
  propLogic87 _ _ _ Shared02.fact37 Shared00.fact215 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact297 : ¬(T2Space (sp10)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact298 : CompactSpace (sp10) :=
  propLogic87 _ _ _ Shared02.fact42 Shared00.fact195 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact299 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact300 : ¬(Finite (sp10)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact301 : T0Space (sp10) :=
  propLogic87 _ _ _ Shared02.fact38 Shared00.fact213 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h646 : (((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace Bool)))
  have h645 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic94 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp7)) fact41 h646
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h648 : (((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)))
  have h647 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic94 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) fact44 h648
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) := by
  have h651 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.HasIsolatedPoint (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    let : TopologyByExample.HasIsolatedPoint (sp7) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h650 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) := propLogic12 (DiscreteTopology (sp7)) (TopologyByExample.HasIsolatedPoint (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) fact47 fact65 h651
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty Bool := by
  have h654 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h654
  have h653 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h654
    exact (inferInstance))
  exact h653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.CountableHomeomorphismGroup (sp3) := by
  have h652 : Nonempty (sp7) := condition118
  have h655 : Nonempty Bool := condition305
  have h656 : (((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * - h652 h655
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h652
    let : Nonempty Bool := h655
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h649 : TopologyByExample.CountableHomeomorphismGroup (sp3) := propLogic126 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp7)) Shared01.fact39 fact50 Shared01.fact125 fact304 h656
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h658 : Nonempty (sp7) := condition118
  have h659 : Nonempty Bool := condition305
  have h660 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp3)))) := by
    clear * - h658 h659
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h658
    let : Nonempty Bool := h659
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp3))))
  have h657 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic126 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp7)) Shared01.fact39 fact48 Shared01.fact121 fact304 h660
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h662 : (((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)))
  have h661 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic94 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact51 h662
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h664 : (((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp3)) → (TopologyByExample.CompactOpenHomeoGroup Bool)))
  have h663 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic94 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact52 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : LocallyConnectedSpace (sp7) := by
  have h668 : (PreirreducibleSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : PreirreducibleSpace (sp7) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (sp7))
  have h667 : LocallyConnectedSpace (sp7) := propLogic0 (PreirreducibleSpace (sp7)) (LocallyConnectedSpace (sp7)) fact68 h668
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TotallyDisconnectedSpace (sp7)) := by
  have h669 : (LocallyConnectedSpace (sp7)) → (TotallyDisconnectedSpace (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : LocallyConnectedSpace (sp7) := h1
    let : TotallyDisconnectedSpace (sp7) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h666 : ¬(TotallyDisconnectedSpace (sp7)) := propLogic53 (DiscreteTopology (sp7)) (LocallyConnectedSpace (sp7)) (TotallyDisconnectedSpace (sp7)) fact310 fact65 h669
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h670 : Nonempty (sp7) := condition118
  have h671 : Nonempty Bool := condition305
  have h672 : (((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace (sp7)))) := by
    clear * - h670 h671
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h670
    let : Nonempty Bool := h671
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp3)) → (TotallyDisconnectedSpace (sp7))))
  have h665 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic154 (TopologyByExample.HomogeneousSpace (sp3)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp7)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp7)) fact311 Shared01.fact80 h672
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h674 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp3))
  have h673 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) fact312 h674
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(PreconnectedSpace (sp3)) := by
  have h677 : Nonempty (sp7) := condition118
  have h678 : Nonempty Bool := condition305
  have h679 : (((PreconnectedSpace (sp3)) → False)) := by
    clear * - h677 h678
    let X : Type _ := sp7
    let Y : Type _ := Bool
    let : Nonempty (sp7) := h677
    let : Nonempty Bool := h678
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp3)) → False))
  have h676 : ¬(PreconnectedSpace (sp3)) := propLogic80 (PreconnectedSpace (sp3)) h679
  exact h676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TotallySeparatedSpace (sp7)) := by
  have h682 : (TotallySeparatedSpace (sp7)) → (T2Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TotallySeparatedSpace (sp7) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (sp7))
  have h681 : ¬(TotallySeparatedSpace (sp7)) := propLogic4 (T2Space (sp7)) (TotallySeparatedSpace (sp7)) fact70 h682
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TotallySeparatedSpace (sp3)) := by
  have h683 : ((TotallySeparatedSpace (sp3)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp3)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Bool))
  have h680 : ¬(TotallySeparatedSpace (sp3)) := propLogic96 (TotallySeparatedSpace (sp3)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp7)) fact315 h683
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h684 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (¬(PreconnectedSpace (sp3))) → (TotallySeparatedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp3))
  have h675 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic82 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) (TotallySeparatedSpace (sp3)) fact314 fact316 h684
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(DiscreteTopology (sp3)) := by
  have h687 : ((DiscreteTopology (sp3)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp3)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Bool))
  have h686 : ¬(DiscreteTopology (sp3)) := propLogic96 (DiscreteTopology (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp7)) fact65 h687
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h688 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (¬(PreconnectedSpace (sp3))) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp3))
  have h685 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic84 (PreconnectedSpace (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact314 fact318 h688
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h690 : (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h689 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic39 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) fact56 Shared01.fact126 h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h692 : ((TopologyByExample.OpenOrbitsSpace (sp3)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp3)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Bool))
  have h691 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic97 (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp7)) fact57 Shared01.fact128 h692
  exact h691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h694 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool)))
  have h693 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic105 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) fact62 Shared01.fact61 h694
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : T0Space (sp3) := by
  have h697 : ((T0Space (sp3)) ↔ (T0Space (sp7)) ∧ (T0Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp3)) ↔ (T0Space (sp7)) ∧ (T0Space Bool))
  have h696 : T0Space (sp3) := propLogic97 (T0Space (sp3)) (T0Space Bool) (T0Space (sp7)) fact64 Shared01.fact41 h697
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h698 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h695 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact307 fact323 fact318 h698
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h700 : (((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable Bool) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (Countable Bool) → (DiscreteTopology Bool)))
  have h699 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic155 (Countable Bool) (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp7)) (SecondCountableTopology Bool) (SecondCountableTopology (sp7)) fact130 Shared01.fact72 fact46 fact65 h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(CompletelyRegularSpace (sp3)) := by
  have h703 : ((CompletelyRegularSpace (sp3)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp3)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Bool))
  have h702 : ¬(CompletelyRegularSpace (sp3)) := propLogic96 (CompletelyRegularSpace (sp3)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp7)) fact133 h703
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h704 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (CompletelyRegularSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp3))
  have h701 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (CompletelyRegularSpace (sp3)) fact326 h704
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : T1Space (sp3) := by
  have h706 : ((T1Space (sp3)) ↔ (T1Space (sp7)) ∧ (T1Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp3)) ↔ (T1Space (sp7)) ∧ (T1Space Bool))
  have h705 : T1Space (sp3) := propLogic97 (T1Space (sp3)) (T1Space Bool) (T1Space (sp7)) fact63 Shared01.fact76 h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(T2Space (sp3)) := by
  have h708 : ((T2Space (sp3)) ↔ (T2Space (sp7)) ∧ (T2Space Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp3)) ↔ (T2Space (sp7)) ∧ (T2Space Bool))
  have h707 : ¬(T2Space (sp3)) := propLogic96 (T2Space (sp3)) (T2Space Bool) (T2Space (sp7)) fact70 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(CompactSpace (sp3)) := by
  have h710 : ((CompactSpace (sp3)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp3)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Bool))
  have h709 : ¬(CompactSpace (sp3)) := propLogic96 (CompactSpace (sp3)) (CompactSpace Bool) (CompactSpace (sp7)) fact73 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h712 : ((TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Bool))
  have h711 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic96 (TopologicalSpace.MetrizableSpace (sp3)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp7)) fact76 h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(Finite (sp3)) := by
  have h714 : ((Finite (sp3)) ↔ (Finite (sp7)) ∧ (Finite Bool)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp3)) ↔ (Finite (sp7)) ∧ (Finite Bool))
  have h713 : ¬(Finite (sp3)) := propLogic96 (Finite (sp3)) (Finite Bool) (Finite (sp7)) fact78 h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h716 : (((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace (sp7))) ∧ ((TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.RigidSpace Unit)))
  have h715 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic88 (TopologyByExample.RigidSpace (sp4)) (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace Unit) fact41 h716
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h718 : (((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h717 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic88 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact44 h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h720 : Nonempty (sp7) := condition118
  have h721 : Nonempty Unit := condition176
  have h722 : (((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp4)))) := by
    clear * - h720 h721
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h720
    let : Nonempty Unit := h721
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp4))))
  have h719 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic124 (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.CountableHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) Shared00.fact198 fact50 Shared00.fact200 fact304 h722
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := by
  have h724 : Nonempty (sp7) := condition118
  have h725 : Nonempty Unit := condition176
  have h726 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp4)))) := by
    clear * - h724 h725
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h724
    let : Nonempty Unit := h725
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp4))))
  have h723 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := propLogic124 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) Shared00.fact198 fact48 Shared00.fact192 fact304 h726
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
  have h728 : (((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)))
  have h727 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := propLogic88 (TopologyByExample.TorsionHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup Unit) fact51 h728
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) := by
  have h730 : (((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup (sp7))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp4)) → (TopologyByExample.CompactOpenHomeoGroup Unit)))
  have h729 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) := propLogic88 (TopologyByExample.CompactOpenHomeoGroup (sp4)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) (TopologyByExample.CompactOpenHomeoGroup Unit) fact52 h730
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := by
  have h732 : Nonempty (sp7) := condition118
  have h733 : Nonempty Unit := condition176
  have h734 : (((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace (sp7)))) := by
    clear * - h732 h733
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h732
    let : Nonempty Unit := h733
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (LocallyCompactSpace (sp7))) ∧ ((TotallyDisconnectedSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp4)) → (TotallyDisconnectedSpace (sp7))))
  have h731 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := propLogic144 (TopologyByExample.HomogeneousSpace (sp4)) (LocallyCompactSpace (sp7)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp7)) (TotallyDisconnectedSpace Unit) fact311 Shared00.fact217 h734
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h736 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h735 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact339 h736
  exact h735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(PreconnectedSpace (sp4)) := by
  have h739 : Nonempty (sp7) := condition118
  have h740 : Nonempty Unit := condition176
  have h741 : (((PreconnectedSpace (sp4)) → False)) := by
    clear * - h739 h740
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h739
    let : Nonempty Unit := h740
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp4)) → False))
  have h738 : ¬(PreconnectedSpace (sp4)) := propLogic80 (PreconnectedSpace (sp4)) h741
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TotallySeparatedSpace (sp4)) := by
  have h743 : ((TotallySeparatedSpace (sp4)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp4)) ↔ (TotallySeparatedSpace (sp7)) ∧ (TotallySeparatedSpace Unit))
  have h742 : ¬(TotallySeparatedSpace (sp4)) := propLogic81 (TotallySeparatedSpace (sp4)) (TotallySeparatedSpace (sp7)) (TotallySeparatedSpace Unit) fact315 h743
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h744 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (¬(PreconnectedSpace (sp4))) → (TotallySeparatedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp4))
  have h737 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic82 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) (TotallySeparatedSpace (sp4)) fact341 fact342 h744
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(DiscreteTopology (sp4)) := by
  have h747 : ((DiscreteTopology (sp4)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp4)) ↔ (DiscreteTopology (sp7)) ∧ (DiscreteTopology Unit))
  have h746 : ¬(DiscreteTopology (sp4)) := propLogic81 (DiscreteTopology (sp4)) (DiscreteTopology (sp7)) (DiscreteTopology Unit) fact65 h747
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := by
  have h748 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (¬(PreconnectedSpace (sp4))) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp4))
  have h745 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := propLogic84 (PreconnectedSpace (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact341 fact344 h748
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h750 : (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h749 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic38 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) fact56 Shared00.fact204 h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h752 : ((TopologyByExample.OpenOrbitsSpace (sp4)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp4)) ↔ (TopologyByExample.OpenOrbitsSpace (sp7)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h751 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic87 (TopologyByExample.OpenOrbitsSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace Unit) fact57 Shared00.fact208 h752
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := by
  have h754 : Nonempty (sp7) := condition118
  have h755 : Nonempty Unit := condition176
  have h756 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp4)))) := by
    clear * - h754 h755
    let X : Type _ := sp7
    let Y : Type _ := Unit
    let : Nonempty (sp7) := h754
    let : Nonempty Unit := h755
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp7)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp4))))
  have h753 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := propLogic99 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact198 Shared00.fact205 fact304 h756
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : T0Space (sp4) := by
  have h759 : ((T0Space (sp4)) ↔ (T0Space (sp7)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp4)) ↔ (T0Space (sp7)) ∧ (T0Space Unit))
  have h758 : T0Space (sp4) := propLogic87 (T0Space (sp4)) (T0Space (sp7)) (T0Space Unit) fact64 Shared00.fact213 h759
  exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h760 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h757 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (T0Space (sp4)) fact336 fact349 fact344 h760
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h762 : (((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable (sp7)) → (DiscreteTopology (sp7))) ∧ ((SecondCountableTopology (sp7)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h761 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic153 (Countable (sp7)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp7)) (DiscreteTopology Unit) (SecondCountableTopology (sp7)) (SecondCountableTopology Unit) fact130 Shared00.fact210 fact46 fact65 h762
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(CompletelyRegularSpace (sp4)) := by
  have h765 : ((CompletelyRegularSpace (sp4)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp4)) ↔ (CompletelyRegularSpace (sp7)) ∧ (CompletelyRegularSpace Unit))
  have h764 : ¬(CompletelyRegularSpace (sp4)) := propLogic81 (CompletelyRegularSpace (sp4)) (CompletelyRegularSpace (sp7)) (CompletelyRegularSpace Unit) fact133 h765
  exact h764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h766 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (CompletelyRegularSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp4))
  have h763 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (CompletelyRegularSpace (sp4)) fact352 h766
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : T1Space (sp4) := by
  have h768 : ((T1Space (sp4)) ↔ (T1Space (sp7)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp4)) ↔ (T1Space (sp7)) ∧ (T1Space Unit))
  have h767 : T1Space (sp4) := propLogic87 (T1Space (sp4)) (T1Space (sp7)) (T1Space Unit) fact63 Shared00.fact215 h768
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(T2Space (sp4)) := by
  have h770 : ((T2Space (sp4)) ↔ (T2Space (sp7)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp4)) ↔ (T2Space (sp7)) ∧ (T2Space Unit))
  have h769 : ¬(T2Space (sp4)) := propLogic81 (T2Space (sp4)) (T2Space (sp7)) (T2Space Unit) fact70 h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(CompactSpace (sp4)) := by
  have h772 : ((CompactSpace (sp4)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp4)) ↔ (CompactSpace (sp7)) ∧ (CompactSpace Unit))
  have h771 : ¬(CompactSpace (sp4)) := propLogic81 (CompactSpace (sp4)) (CompactSpace (sp7)) (CompactSpace Unit) fact73 h772
  exact h771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h774 : ((TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace (sp7)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h773 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic81 (TopologicalSpace.MetrizableSpace (sp4)) (TopologicalSpace.MetrizableSpace (sp7)) (TopologicalSpace.MetrizableSpace Unit) fact76 h774
  exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(Finite (sp4)) := by
  have h776 : ((Finite (sp4)) ↔ (Finite (sp7)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp7
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp4)) ↔ (Finite (sp7)) ∧ (Finite Unit))
  have h775 : ¬(Finite (sp4)) := propLogic81 (Finite (sp4)) (Finite (sp7)) (Finite Unit) fact78 h776
  exact h775
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨Shared02.fact59, Shared02.fact52, Shared02.fact51, Shared02.fact41, Shared02.fact61, Shared02.fact43, fact2, fact1, fact0, fact3, Shared02.fact55, Shared02.fact54, Shared02.fact56, Shared02.fact36, Shared02.fact39, fact4, Shared02.fact37, Shared02.fact57, Shared02.fact42, Shared02.fact50, Shared02.fact58, Shared02.fact40, Shared02.fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false Shared02.fact59) (dec_false Shared02.fact52) (dec_false Shared02.fact51) (dec_false Shared02.fact41) (dec_false Shared02.fact61) (dec_true Shared02.fact43) (dec_true fact2) (dec_true fact1) (dec_true fact0) (dec_false fact3) (dec_true Shared02.fact55) (dec_true Shared02.fact54) (dec_false Shared02.fact56) (dec_true Shared02.fact36) (dec_false Shared02.fact39) (dec_false fact4) (dec_true Shared02.fact37) (dec_false Shared02.fact57) (dec_true Shared02.fact42) (dec_true Shared02.fact50) (dec_false Shared02.fact58) (dec_false Shared02.fact40) (dec_false Shared02.fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared02.fact38, realises24⟩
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
-- 00000000000010000001000: closed-extension(countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact86, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact98, fact88, fact97, fact99, fact101, fact102, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact86) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact98) (dec_false fact88) (dec_false fact97) (dec_false fact99) (dec_true fact101) (dec_false fact102) (dec_false fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact87, realises86⟩
-- 00000000001000001000000: sum(closed-annulus, cofinite-refinement-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact113, fact114, fact121, fact123, fact124, fact112, fact125, fact126, fact131, fact135, fact136, fact137, fact138, fact119, fact139, fact122, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) = (fun i ↦ (66560 : Nat).testBit i.val) :=
  Core.mk_realises 66560 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact121) (dec_false fact123) (dec_true fact124) (dec_false fact112) (dec_false fact125) (dec_false fact126) (dec_false fact131) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact119) (dec_false fact139) (dec_false fact122) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (66560 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)), inferInstance, fact141, realises93⟩
-- 00000000001101101000000: sum(baire-metric-c, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact142, fact143, fact144, fact145, fact146, fact147, fact149, fact150, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact162, fact163, fact164, fact165, fact151, fact166, fact154, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (93184 : Nat).testBit i.val) :=
  Core.mk_realises 93184 (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact151) (dec_false fact166) (dec_false fact154) (dec_false fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93184 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact168, realises112⟩
-- 00000000001111101000000: sum(cocountable-reals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact177, fact178, fact181, fact183, fact184, fact185, fact187, fact188, fact189, fact191, fact192, fact193, fact194, fact179, fact195, fact182, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)) = (fun i ↦ (97280 : Nat).testBit i.val) :=
  Core.mk_realises 97280 (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact177) (dec_false fact178) (dec_false fact181) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact179) (dec_false fact195) (dec_false fact182) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (97280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)), inferInstance, fact197, realises117⟩
-- 00000011101101101100000: product(baire-metric-c, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact199, fact200, fact201, fact202, fact203, fact204, fact206, fact210, fact213, fact214, fact216, fact218, fact219, fact222, fact224, fact230, fact231, fact232, fact233, fact234, fact229, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (224704 : Nat).testBit i.val) :=
  Core.mk_realises 224704 (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact206) (dec_true fact210) (dec_true fact213) (dec_false fact214) (dec_true fact216) (dec_true fact218) (dec_false fact219) (dec_true fact222) (dec_true fact224) (dec_false fact230) (dec_true fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact229) (dec_false fact235) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224704 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact228, realises122⟩
-- 00000100000010000010000: sum(sierpinski-cube, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact241, fact242, fact243, fact244, fact245, fact248, fact249, fact252, fact256, fact259, fact260, fact262, fact263, fact264, fact266, fact268, fact251, fact269, fact270, fact254, fact271, fact258, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (266272 : Nat).testBit i.val) :=
  Core.mk_realises 266272 (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact248) (dec_false fact249) (dec_false fact252) (dec_false fact256) (dec_false fact259) (dec_false fact260) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact266) (dec_false fact268) (dec_false fact251) (dec_false fact269) (dec_true fact270) (dec_false fact254) (dec_false fact271) (dec_false fact258) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, fact250, realises127⟩
-- 00000100001111001010000: sum(cofinite-naturals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Unit)))) := ⟨fact274, fact275, fact276, fact277, fact278, fact280, fact281, fact282, fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact295, fact296, fact297, fact298, fact284, fact299, fact287, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Unit)) = (fun i ↦ (343072 : Nat).testBit i.val) :=
  Core.mk_realises 343072 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact286) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_true fact298) (dec_false fact284) (dec_false fact299) (dec_false fact287) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (343072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Unit)), inferInstance, fact301, realises160⟩
-- 00110000001100001000000: sum(cofinite-refinement-gap-grid, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) := ⟨fact302, fact303, fact306, fact307, fact308, fact309, fact312, fact313, fact317, fact319, fact320, fact321, fact322, fact324, fact325, fact327, fact328, fact329, fact330, fact314, fact331, fact318, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)) = (fun i ↦ (68620 : Nat).testBit i.val) :=
  Core.mk_realises 68620 (dec_false fact302) (dec_false fact303) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact312) (dec_false fact313) (dec_false fact317) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact314) (dec_false fact331) (dec_false fact318) (dec_false fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68620 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)), inferInstance, fact323, realises171⟩
-- 00110000001110001000000: sum(cofinite-refinement-gap-grid, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) := ⟨fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact343, fact345, fact346, fact347, fact348, fact350, fact351, fact353, fact354, fact355, fact356, fact341, fact357, fact344, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)) = (fun i ↦ (72716 : Nat).testBit i.val) :=
  Core.mk_realises 72716 (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact343) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_false fact350) (dec_false fact351) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact341) (dec_false fact357) (dec_false fact344) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)), inferInstance, fact349, realises173⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
