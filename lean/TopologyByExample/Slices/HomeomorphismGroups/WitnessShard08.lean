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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RealLine
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 08 for explicit study spaces.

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
  propLogic38 _ _ _ Shared02.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic38 _ _ _ Shared02.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic38 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic38 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic38 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval) :=
  have h13 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h13
  have _h12 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h13
    exact (inferInstance))
  have _h14 : Nonempty unitInterval := inferInstance
  propLogic96 _ _ _ _ _ Shared02.fact0 Shared02.fact6 Shared02.fact45 Shared02.fact54 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have h18 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h18
  have _h17 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h18
    exact (inferInstance))
  have _h19 : Nonempty unitInterval := inferInstance
  propLogic97 _ _ _ _ _ Shared02.fact28 Shared02.fact63 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact8 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h26 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h26
  have _h25 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h26
    exact (inferInstance))
  have _h27 : Nonempty unitInterval := inferInstance
  propLogic44 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic39 _ _ _ Shared02.fact64 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic46 _ _ _ fact8 fact9 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact11 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact12 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic36 _ _ _ Shared02.fact14 Shared02.fact51 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact13 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  have h38 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h38
  have _h37 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h38
    exact (inferInstance))
  have _h39 : Nonempty unitInterval := inferInstance
  propLogic98 _ _ _ _ Shared02.fact0 Shared02.fact54 Shared02.fact57 («conditional_rule.sum-dn-open-orbits-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact14 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have h43 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h43
  have _h42 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h43
    exact (inferInstance))
  have _h44 : Nonempty unitInterval := inferInstance
  propLogic99 _ _ _ _ Shared02.fact0 Shared02.fact55 Shared02.fact54 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact15 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ ⊕ unitInterval)))
private theorem fact16 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic100 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact21 Shared02.fact61 Shared02.fact0 Shared02.fact54 Shared02.fact48 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact17 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact18 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic101 _ _ _ Shared02.fact24 Shared02.fact52 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact19 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic101 _ _ _ Shared02.fact23 Shared02.fact44 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact20 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic102 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact21 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic101 _ _ _ Shared02.fact16 Shared02.fact43 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact22 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic39 _ _ _ Shared02.fact50 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact23 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic102 _ _ _ Shared02.fact1 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact24 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic101 _ _ _ Shared02.fact22 Shared02.fact62 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic38 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact26 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic38 _ _ _ Shared00.fact38 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact27 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic38 _ _ _ Shared00.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact28 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic38 _ _ _ Shared00.fact22 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact29 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic38 _ _ _ Shared00.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact30 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h77 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h78 : Nonempty Unit := inferInstance
  propLogic96 _ _ _ _ _ Shared03.fact35 Shared00.fact25 Shared03.fact33 Shared00.fact40 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem fact31 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h81 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h82 : Nonempty Unit := inferInstance
  propLogic93 _ _ _ _ _ Shared00.fact54 Shared03.fact54 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact32 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact33 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h88 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h89 : Nonempty Unit := inferInstance
  propLogic44 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact34 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic102 _ _ _ Shared00.fact55 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact35 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic46 _ _ _ fact33 fact34 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact36 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact37 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic36 _ _ _ Shared00.fact39 Shared03.fact40 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact38 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic36 _ _ _ Shared00.fact47 Shared03.fact43 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact39 : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h101 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h102 : Nonempty Unit := inferInstance
  propLogic99 _ _ _ _ Shared03.fact35 Shared03.fact41 Shared00.fact40 («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem fact40 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic36 _ _ _ Shared00.fact46 Shared03.fact48 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact41 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic36 _ _ _ Shared00.fact32 Shared03.fact36 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact42 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact43 : T1Space (ℝ ⊕ Unit) :=
  propLogic101 _ _ _ Shared00.fact52 Shared03.fact51 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact44 : T2Space (ℝ ⊕ Unit) :=
  propLogic101 _ _ _ Shared00.fact51 Shared03.fact52 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem fact45 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic102 _ _ _ Shared00.fact24 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact46 : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic101 _ _ _ Shared00.fact45 Shared03.fact42 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact47 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic102 _ _ _ Shared00.fact35 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact48 : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogic102 _ _ _ Shared00.fact37 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem fact49 : T0Space (ℝ ⊕ Unit) :=
  propLogic101 _ _ _ Shared00.fact53 Shared03.fact49 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem fact50 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic91 _ _ Shared02.fact39 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact51 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic91 _ _ Shared02.fact35 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact52 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic92 _ _ Shared02.fact32 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic92 _ _ Shared02.fact29 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact54 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic91 _ _ Shared02.fact34 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact55 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic91 _ _ Shared02.fact31 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact56 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h137 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic76 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact57 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact60 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic92 _ _ Shared02.fact38 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h148 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic78 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact62 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic79 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact63 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact64 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h155 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact65 : T0Space (sp0) :=
  propLogic92 _ _ Shared02.fact40 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : ¬(T2Space (sp0)) :=
  have _h161 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact68 : ¬(R0Space (sp0)) :=
  have _h166 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-r0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp0)))
private theorem fact70 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ Shared02.fact30 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic79 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact72 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact73 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h179 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact75 : ¬(DiscreteTopology (sp0)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact76 : ¬(Finite (sp0)) :=
  propLogic91 _ _ Shared02.fact33 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic91 _ _ Shared02.fact39 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact78 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic91 _ _ Shared02.fact35 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact79 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic92 _ _ Shared02.fact32 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact80 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic92 _ _ Shared02.fact29 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact81 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic91 _ _ Shared02.fact34 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact82 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic91 _ _ Shared02.fact31 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact83 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h197 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic76 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact85 : T0Space (sp1) :=
  propLogic92 _ _ Shared02.fact40 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact86 : ¬(DiscreteTopology (sp1)) :=
  have _h205 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact87 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic73 _ _ _ _ fact80 fact85 fact86 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact88 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact89 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic92 _ _ Shared02.fact38 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact90 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h213 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic78 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact91 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic79 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact92 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact93 : Countable TopologyByExample.RightOrderIntegers :=
  propLogic23 _ _ _ Shared02.fact37 Shared02.fact32 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact94 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h224 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic80 _ _ fact94 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact96 : ¬(T2Space (sp1)) :=
  have _h228 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ _ fact85 fact96 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact98 : ¬(T1Space (sp1)) :=
  have _h232 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact99 : CompactSpace (sp1) :=
  propLogic79 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact100 : PreconnectedSpace (sp1) :=
  propLogic79 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h239 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact102 : ¬(Finite (sp1)) :=
  propLogic91 _ _ Shared02.fact33 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
-- 00000100001010001100100: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (T1Space (ℕ ⊕ unitInterval)) ∧ (T2Space (ℕ ⊕ unitInterval)) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval)) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(Finite (ℕ ⊕ unitInterval))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact8, fact21, fact22, fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  Core.mk_realises 1250336 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_false fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_false fact8) (dec_true fact21) (dec_false fact22) (dec_false fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, fact24, realises13⟩
-- 00000100001111101100100: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (T1Space (ℝ ⊕ Unit)) ∧ (T2Space (ℝ ⊕ Unit)) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit)) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(Finite (ℝ ⊕ Unit))) := ⟨fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact33, fact46, fact47, fact48⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  Core.mk_realises 1276960 (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact35) (dec_false fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_false fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact33) (dec_true fact46) (dec_false fact47) (dec_false fact48)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, fact49, realises19⟩
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact67, fact69, fact66, fact70, fact72, fact73, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact69) (dec_false fact66) (dec_false fact70) (dec_true fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact65, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact87, fact88, fact89, fact90, fact91, fact92, fact95, fact97, fact98, fact96, fact99, fact100, fact101, fact86, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact96) (dec_true fact99) (dec_true fact100) (dec_false fact101) (dec_false fact86) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact85, realises31⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
