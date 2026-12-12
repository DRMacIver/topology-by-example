/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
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
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.RightOrderTopologies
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared03.fact60 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared03.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty ℕ := by
  have h13 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h13
  have h12 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h13
    exact (inferInstance))
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty unitInterval := by
  have h15 : Nonempty unitInterval := inferInstance
  exact h15
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval) :=
  have _h14 : Nonempty ℕ := condition5
  have _h16 : Nonempty unitInterval := condition6
  propLogic137 _ _ _ _ _ Shared03.fact41 Shared03.fact47 Shared02.fact90 Shared02.fact98 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h19 : Nonempty ℕ := condition5
  have _h20 : Nonempty unitInterval := condition6
  propLogic141 _ _ _ _ _ Shared03.fact69 Shared02.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact10 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h26 : Nonempty ℕ := condition5
  have _h27 : Nonempty unitInterval := condition6
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact11 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic92 _ _ _ Shared02.fact106 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic60 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact13 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic92 _ _ _ Shared02.fact94 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic48 _ _ _ fact10 fact13 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic37 _ _ _ Shared03.fact55 Shared02.fact95 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic92 _ _ _ Shared02.fact101 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact17 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h41 : Nonempty ℕ := condition5
  have _h42 : Nonempty unitInterval := condition6
  propLogic139 _ _ _ _ Shared03.fact41 Shared02.fact99 Shared02.fact98 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact18 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ ⊕ unitInterval)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact62 Shared02.fact103 Shared03.fact41 Shared02.fact98 Shared02.fact93 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact21 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic138 _ _ _ Shared03.fact65 Shared02.fact96 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact22 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic138 _ _ _ Shared03.fact64 Shared02.fact89 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact23 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic107 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact24 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic138 _ _ _ Shared03.fact57 Shared02.fact88 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact25 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic107 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact26 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic138 _ _ _ Shared03.fact63 Shared02.fact104 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact27 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
private theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic108 _ _ fact28 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact30 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
private theorem fact31 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact31 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact33 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
private theorem fact34 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic16 _ _ fact33 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact35 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
private theorem fact36 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic16 _ _ fact35 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact30 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact38 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic108 _ _ fact27 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h79 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h79
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h80 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact41 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact42 : T0Space (sp0) :=
  propLogic16 _ _ fact41 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact43 : ¬(T1Space (sp0)) :=
  have _h86 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact44 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact45 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact47 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
private theorem fact48 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact50 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic16 _ _ fact49 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h100 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic101 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact52 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic102 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h107 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact55 : ¬(T2Space (sp0)) :=
  have _h111 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ _ fact42 fact55 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact57 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
private theorem fact58 : ¬(CompactSpace (sp0)) :=
  propLogic108 _ _ fact57 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact59 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic102 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact60 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact61 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h124 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact63 : ¬(DiscreteTopology (sp0)) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact64 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact65 : ¬(Finite (sp0)) :=
  propLogic108 _ _ fact64 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic108 _ _ fact28 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic108 _ _ fact31 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact68 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic16 _ _ fact33 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic16 _ _ fact35 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact70 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic108 _ _ fact30 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic108 _ _ fact27 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h144 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact73 : T0Space (sp1) :=
  propLogic16 _ _ fact41 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : ¬(T1Space (sp1)) :=
  have _h150 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact75 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic10 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact76 : ¬(DiscreteTopology (sp1)) :=
  have _h155 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic121 _ _ _ _ fact69 fact73 fact76 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic16 _ _ fact49 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact80 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h163 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic101 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact81 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic102 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact82 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
private theorem fact84 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic41 _ _ fact83 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h172 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic131 _ _ fact84 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact86 : ¬(CompletelyRegularSpace (sp1)) :=
  have _h176 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact88 : ¬(T2Space (sp1)) :=
  have _h180 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact89 : CompactSpace (sp1) :=
  propLogic102 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact90 : PreconnectedSpace (sp1) :=
  propLogic102 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h187 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact92 : ¬(Finite (sp1)) :=
  propLogic108 _ _ fact64 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact93 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic10 _ _ _ fact41 fact93 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact94 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact96 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact97 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact98 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic99 _ _ _ fact47 fact97 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact99 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic121 _ _ _ _ fact35 fact41 fact99 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact101 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogic10 _ _ _ fact41 fact101 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact103 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact105 : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) := TopologyByExample.HomeoGroups.rightOrderNat_rigid
private theorem fact106 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact107 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact108 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact109 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact110 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕ)))
private theorem fact111 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h223 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h223
  (by
    let X := ℕ
    let h_nontrivial := h223
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact112 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ _ fact105 fact111 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact114 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact115 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
private theorem fact116 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact117 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic121 _ _ _ _ fact108 fact114 fact116 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact118 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact119 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h239 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h239
  have h240 : Countable ℕ := inferInstance
  let : Countable ℕ := h240
  have h241 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h239
    let h_countable := h240
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h239
    let h_countable := h240
    let h_countable_cofinal := h241
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition120 : Nonempty (Topology.WithUpper ℕ) := by
  have h243 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h244 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h243
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h244
  have h242 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h243
    let h_nonempty := h244
    exact (inferInstance))
  exact h242
private theorem fact121 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h245 : Nonempty (Topology.WithUpper ℕ) := condition120
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
private theorem fact123 : ¬(Finite (Topology.WithUpper ℕ)) :=
  propLogic24 _ _ _ fact114 fact122 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper ℕ)))
private theorem fact124 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic26 _ _ _ fact106 fact123 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕ)))
private theorem fact125 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ _ fact105 fact111 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ) :=
  propLogic122 _ _ _ fact105 fact111 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)) (h2 := h2))
private theorem fact127 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ _ fact126 fact111 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact129 : Countable (Topology.WithUpper ℕ) :=
  have h260 : Countable ℕ := inferInstance
  let : Countable ℕ := h260
  (by
    let X := ℕ
    let h_countable := h260
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact130 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact131 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic120 _ _ _ fact131 fact116 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact133 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic19 _ _ _ fact129 fact132 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact134 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact135 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic32 _ _ _ fact134 fact111 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact136 : CompactSpace (Topology.WithUpper ℕ) :=
  have h272 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h272
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
private theorem fact137 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact138 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact139 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact140 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ)) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕ)))
-- 00000100001010001100100: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (T1Space (ℕ ⊕ unitInterval)) ∧ (T2Space (ℕ ⊕ unitInterval)) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval)) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(Finite (ℕ ⊕ unitInterval))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact12, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact10, fact24, fact13, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  Core.mk_realises 1250336 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact12) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_true fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_true fact22) (dec_false fact23) (dec_false fact10) (dec_true fact24) (dec_false fact13) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, fact26, realises13⟩
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact29, fact32, fact34, fact36, fact37, fact38, fact40, fact44, fact45, fact46, fact50, fact51, fact52, fact53, fact54, fact56, fact43, fact55, fact58, fact60, fact61, fact63, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false fact29) (dec_false fact32) (dec_true fact34) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact43) (dec_false fact55) (dec_false fact58) (dec_true fact60) (dec_false fact61) (dec_false fact63) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact42, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact75, fact77, fact78, fact79, fact80, fact81, fact82, fact85, fact87, fact74, fact88, fact89, fact90, fact91, fact76, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact85) (dec_false fact87) (dec_false fact74) (dec_false fact88) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_false fact76) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact73, realises31⟩
-- 00110010011100000001000: right-order-integers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨fact28, fact31, fact33, fact35, fact30, fact27, fact48, fact94, fact95, fact47, fact49, fact96, fact98, fact100, fact83, fact102, fact93, fact101, fact57, fact103, fact104, fact99, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false fact28) (dec_false fact31) (dec_true fact33) (dec_true fact35) (dec_false fact30) (dec_false fact27) (dec_true fact48) (dec_false fact94) (dec_false fact95) (dec_true fact47) (dec_true fact49) (dec_true fact96) (dec_false fact98) (dec_false fact100) (dec_false fact83) (dec_false fact102) (dec_false fact93) (dec_false fact101) (dec_false fact57) (dec_true fact103) (dec_false fact104) (dec_false fact99) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, fact41, realises32⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨fact105, fact106, fact107, fact108, fact109, fact110, fact112, fact113, fact117, fact118, fact124, fact125, fact126, fact127, fact115, fact128, fact133, fact135, fact136, fact139, fact140, fact116, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_false fact112) (dec_false fact113) (dec_false fact117) (dec_false fact118) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact115) (dec_false fact128) (dec_false fact133) (dec_false fact135) (dec_true fact136) (dec_true fact139) (dec_false fact140) (dec_false fact116) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, fact114, realises49⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
