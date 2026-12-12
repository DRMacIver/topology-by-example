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
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RefinementOrder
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
private noncomputable abbrev sp0 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp1 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic100 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic100 _ _ _ Shared02.fact48 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic100 _ _ _ Shared02.fact47 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic100 _ _ _ Shared02.fact38 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic100 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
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
  propLogic147 _ _ _ _ _ Shared02.fact36 Shared02.fact42 Shared03.fact84 Shared03.fact93 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h19 : Nonempty ℕ := condition5
  have _h20 : Nonempty unitInterval := condition6
  propLogic152 _ _ _ _ _ Shared02.fact64 Shared03.fact100 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact10 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h26 : Nonempty ℕ := condition5
  have _h27 : Nonempty unitInterval := condition6
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact11 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic101 _ _ _ Shared03.fact101 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic59 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact13 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic101 _ _ _ Shared03.fact89 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic50 _ _ _ fact10 fact13 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic22 _ _ _ Shared02.fact50 Shared03.fact90 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic101 _ _ _ Shared03.fact96 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact17 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h41 : Nonempty ℕ := condition5
  have _h42 : Nonempty unitInterval := condition6
  propLogic149 _ _ _ _ Shared02.fact36 Shared03.fact94 Shared03.fact93 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact18 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic11 _ _ fact16 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ ⊕ unitInterval)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact57 Shared03.fact98 Shared02.fact36 Shared03.fact93 Shared03.fact87 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact21 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic148 _ _ _ Shared02.fact60 Shared03.fact91 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact22 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic148 _ _ _ Shared02.fact59 Shared03.fact83 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact23 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic108 _ _ _ Shared02.fact41 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact24 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic148 _ _ _ Shared02.fact52 Shared03.fact82 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact25 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic108 _ _ _ Shared02.fact37 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact26 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic148 _ _ _ Shared02.fact58 Shared03.fact99 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact27 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
private theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic111 _ _ fact28 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact30 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
private theorem fact31 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic111 _ _ fact31 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact33 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
private theorem fact34 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic29 _ _ fact33 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact35 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
private theorem fact36 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic29 _ _ fact35 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic111 _ _ fact30 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact38 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic111 _ _ fact27 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h79 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h79
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h80 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic102 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact41 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact42 : T0Space (sp2) :=
  propLogic29 _ _ fact41 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact43 : ¬(T1Space (sp2)) :=
  have _h86 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact44 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic27 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact45 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact44 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact40 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact47 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
private theorem fact48 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact50 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic29 _ _ fact49 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h100 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic103 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact52 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic104 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h107 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact55 : ¬(T2Space (sp2)) :=
  have _h111 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic27 _ _ _ fact42 fact55 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact57 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
private theorem fact58 : ¬(CompactSpace (sp2)) :=
  propLogic111 _ _ fact57 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact59 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic104 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact60 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact61 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h124 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact63 : ¬(DiscreteTopology (sp2)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp2)))
private theorem fact64 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic11 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact65 : ¬(Finite (sp2)) :=
  propLogic111 _ _ fact64 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic111 _ _ fact28 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic111 _ _ fact31 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact68 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic29 _ _ fact33 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  propLogic29 _ _ fact35 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact70 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic111 _ _ fact30 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic111 _ _ fact27 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h144 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic102 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact73 : T0Space (sp3) :=
  propLogic29 _ _ fact41 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : ¬(T1Space (sp3)) :=
  have _h150 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact75 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic27 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact76 : ¬(DiscreteTopology (sp3)) :=
  have _h155 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic110 _ _ _ _ fact69 fact73 fact76 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic11 _ _ fact72 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic29 _ _ fact49 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact80 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h163 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic103 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact81 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic104 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact82 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic11 _ _ fact80 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
private theorem fact84 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic47 _ _ fact83 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h172 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic131 _ _ fact84 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact86 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h176 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact88 : ¬(T2Space (sp3)) :=
  have _h180 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact89 : CompactSpace (sp3) :=
  propLogic104 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact90 : PreconnectedSpace (sp3) :=
  propLogic104 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h187 : Nonempty TopologyByExample.RightOrderIntegers := condition39
  propLogic57 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact92 : ¬(Finite (sp3)) :=
  propLogic111 _ _ fact64 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact93 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic27 _ _ _ fact41 fact93 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic11 _ _ fact94 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact96 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact97 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact98 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic38 _ _ _ fact47 fact97 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact99 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic110 _ _ _ _ fact35 fact41 fact99 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogic38 _ _ _ fact47 fact27 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact102 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic11 _ _ fact93 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact103 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact105 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic66 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact106 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact107 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact108 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact109 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ Shared01.fact92 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact110 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic16 _ _ _ Shared00.fact1 Shared00.fact2 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h224 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h226 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h226
private theorem fact113 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h225 : Nontrivial TopologyByExample.RealProjectivePlane := condition111
  have _h227 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition112
  propLogic125 _ _ _ _ _ Shared01.fact79 Shared00.fact34 Shared01.fact77 fact110 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact114 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h230 : Nontrivial TopologyByExample.RealProjectivePlane := condition111
  have _h231 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition112
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact79 Shared00.fact34 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact115 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h237 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h237
private theorem fact117 : ¬(PreconnectedSpace (sp0)) :=
  have _h238 : Nonempty TopologyByExample.RealProjectivePlane := condition116
  have _h239 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition112
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact118 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ Shared01.fact85 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact119 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ fact118 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact120 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic70 _ _ _ fact119 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic59 _ _ _ fact117 fact120 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact122 : ¬(DiscreteTopology (sp0)) :=
  propLogic69 _ _ _ Shared00.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact123 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ fact117 fact122 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact124 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic45 _ _ _ Shared01.fact83 Shared00.fact24 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact125 : TopologyByExample.OpenOrbitsSpace (sp0) :=
  propLogic67 _ _ _ Shared01.fact88 Shared00.fact28 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h257 : Nontrivial TopologyByExample.RealProjectivePlane := condition111
  have _h258 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition112
  propLogic61 _ _ _ _ Shared01.fact79 Shared00.fact34 Shared01.fact86 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact127 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) :=
  propLogic45 _ _ _ Shared01.fact87 Shared00.fact30 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact128 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic45 _ _ _ Shared01.fact80 Shared00.fact20 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact130 : T1Space (sp0) :=
  propLogic67 _ _ _ Shared01.fact91 Shared00.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact131 : T2Space (sp0) :=
  propLogic67 _ _ _ Shared01.fact76 Shared00.fact2 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact132 : CompactSpace (sp0) :=
  propLogic67 _ _ _ Shared01.fact74 Shared00.fact1 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact134 : ¬(Finite (sp0)) :=
  propLogic69 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact135 : T0Space (sp0) :=
  propLogic67 _ _ _ Shared01.fact90 Shared00.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h279 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h278 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic91 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact86 h279
  exact h278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h281 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h280 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic91 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact79 h281
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h283 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-countable-homeomorphism-group» (X := X) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h282 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic91 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact73 h283
  exact h282
private theorem fact139 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h285 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h284 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic91 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact87 h285
  exact h284
private theorem fact141 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : TopologyByExample.HomogeneousSpace (sp1) := by
  have h287 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h286 : TopologyByExample.HomogeneousSpace (sp1) := propLogic0 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact69 h287
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h289 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h288 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact139 fact140 h289
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h291 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h290 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact143 h291
  exact h290
private theorem fact145 : TopologyByExample.UniquelyHomogeneousSpace (sp1) := TopologyByExample.Spaces.RealLayeredSpace.refined_unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h293 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h292 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact80 h293
  exact h292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h295 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h294 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic0 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact70 h295
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h297 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h296 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic91 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact82 h297
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : T1Space (sp1) := by
  have h301 : (((T1Space (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp1))))
  have h300 : T1Space (sp1) := propLogic104 (T1Space (sp1)) h301
  exact h300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : T0Space (sp1) := by
  have h302 : (T1Space (sp1)) → (T0Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp1))
  have h299 : T0Space (sp1) := propLogic0 (T0Space (sp1)) (T1Space (sp1)) fact149 h302
  exact h299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(DiscreteTopology (sp1)) := by
  have h304 : (DiscreteTopology (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp1))
  have h303 : ¬(DiscreteTopology (sp1)) := propLogic11 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (DiscreteTopology (sp1)) fact141 h304
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h305 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (T0Space (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    let : T0Space (sp1) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h298 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic110 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (T0Space (sp1)) fact139 fact150 fact151 h305
  exact h298
private theorem fact153 : TopologicalSpace.SeparableSpace (sp1) := TopologyByExample.Spaces.RealLayeredSpace.refined_separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h307 : (TopologicalSpace.SeparableSpace (sp1)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp1) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h3
    exact («conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h306 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic15 (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact153 fact145 fact151 h307
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h309 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp1))
  have h308 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic38 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact145 fact141 h309
  exact h308
private theorem fact156 : PreirreducibleSpace (sp1) := TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(Subsingleton (sp1)) := by
  have h312 : ((Subsingleton (sp1)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp1)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X))
  have h311 : ¬(Subsingleton (sp1)) := propLogic111 (Subsingleton (sp1)) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact81 h312
  exact h311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(T2Space (sp1)) := by
  have h313 : (PreirreducibleSpace (sp1)) → (T2Space (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : PreirreducibleSpace (sp1) := h1
    let : T2Space (sp1) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h310 : ¬(T2Space (sp1)) := propLogic36 (PreirreducibleSpace (sp1)) (Subsingleton (sp1)) (T2Space (sp1)) fact156 fact157 h313
  exact h310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(CompactSpace (sp1)) := by
  have h315 : ((CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h314 : ¬(CompactSpace (sp1)) := propLogic111 (CompactSpace (sp1)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact77 h315
  exact h314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : TopologyByExample.StronglyConnectedSpace (sp1) := by
  have h318 : (PreirreducibleSpace (sp1)) → (TopologyByExample.StronglyConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : PreirreducibleSpace (sp1) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp1))
  have h317 : TopologyByExample.StronglyConnectedSpace (sp1) := propLogic1 (PreirreducibleSpace (sp1)) (TopologyByExample.StronglyConnectedSpace (sp1)) fact156 h318
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : PreconnectedSpace (sp1) := by
  have h319 : (TopologyByExample.StronglyConnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp1) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h316 : PreconnectedSpace (sp1) := propLogic0 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyConnectedSpace (sp1)) fact160 h319
  exact h316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h323 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h322 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic154 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact67 Shared02.fact66 Shared02.fact74 h323
  exact h322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(SecondCountableTopology (sp1)) := by
  have h324 : (((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-second-countable» (X := X) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h321 : ¬(SecondCountableTopology (sp1)) := propLogic91 (SecondCountableTopology (sp1)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) fact162 h324
  exact h321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h325 : (TopologicalSpace.MetrizableSpace (sp1)) → (TopologicalSpace.SeparableSpace (sp1)) → (SecondCountableTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    let : TopologicalSpace.SeparableSpace (sp1) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp1))
  have h320 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic5 (TopologicalSpace.MetrizableSpace (sp1)) (SecondCountableTopology (sp1)) (TopologicalSpace.SeparableSpace (sp1)) fact153 fact163 h325
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(Finite (sp1)) := by
  have h327 : ((Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h326 : ¬(Finite (sp1)) := propLogic111 (Finite (sp1)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact78 h327
  exact h326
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
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨fact28, fact31, fact33, fact35, fact30, fact27, fact48, fact94, fact95, fact47, fact49, fact96, fact98, fact100, fact83, fact101, fact93, fact102, fact57, fact103, fact104, fact99, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false fact28) (dec_false fact31) (dec_true fact33) (dec_true fact35) (dec_false fact30) (dec_false fact27) (dec_true fact48) (dec_false fact94) (dec_false fact95) (dec_true fact47) (dec_true fact49) (dec_true fact96) (dec_false fact98) (dec_false fact100) (dec_false fact83) (dec_false fact101) (dec_false fact93) (dec_false fact102) (dec_false fact57) (dec_true fact103) (dec_false fact104) (dec_false fact99) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, fact41, realises32⟩
-- 00000100001111101110000: sum(real-projective-plane, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact105, fact106, fact107, fact108, fact109, fact113, fact114, fact115, fact121, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact117, fact133, fact122, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (490528 : Nat).testBit i.val) :=
  Core.mk_realises 490528 (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact121) (dec_false fact123) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_false fact117) (dec_false fact133) (dec_false fact122) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (490528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact135, realises73⟩
-- 00010010011100001001000: refined-real-layers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := ⟨fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact152, fact154, fact155, fact149, fact158, fact159, fact161, fact164, fact151, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (593480 : Nat).testBit i.val) :=
  Core.mk_realises 593480 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_false fact152) (dec_false fact154) (dec_false fact155) (dec_true fact149) (dec_false fact158) (dec_false fact159) (dec_true fact161) (dec_false fact164) (dec_false fact151) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, fact150, realises77⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
