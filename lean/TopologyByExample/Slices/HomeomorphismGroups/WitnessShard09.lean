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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated witness proof shard 09 for explicit study spaces.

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
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic68 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic68 _ _ _ Shared02.fact45 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic68 _ _ _ Shared02.fact44 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic68 _ _ _ Shared02.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic68 _ _ _ Shared02.fact58 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic6 _ _ _ Shared00.fact100 Shared00.fact103 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℝ := by
  have h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty ℕ := by
  have h17 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h17
  have h16 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h17
    exact (inferInstance))
  exact h16
private theorem fact8 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h15 : Nonempty ℝ := condition6
  have _h18 : Nonempty ℕ := condition7
  propLogic79 _ _ _ _ _ Shared03.fact54 Shared00.fact91 Shared02.fact39 fact5 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h21 : Nonempty ℝ := condition6
  have _h22 : Nonempty ℕ := condition7
  propLogic137 _ _ _ _ _ Shared00.fact120 Shared02.fact61 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact11 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h28 : Nonempty ℝ := condition6
  have _h29 : Nonempty ℕ := condition7
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic72 _ _ _ Shared00.fact121 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic72 _ _ _ Shared00.fact103 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic49 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic14 _ _ _ Shared00.fact107 Shared02.fact47 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic69 _ _ _ Shared00.fact114 Shared02.fact51 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic73 _ _ _ Shared00.fact108 Shared02.fact48 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact19 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic14 _ _ _ Shared00.fact113 Shared02.fact50 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic14 _ _ _ Shared00.fact99 Shared02.fact43 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact22 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic69 _ _ _ Shared00.fact118 Shared03.fact70 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact23 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic69 _ _ _ Shared00.fact117 Shared03.fact61 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic71 _ _ _ Shared03.fact56 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic69 _ _ _ Shared00.fact112 Shared03.fact60 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic71 _ _ _ Shared03.fact55 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact27 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic69 _ _ _ Shared00.fact119 Shared03.fact68 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared00.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared00.fact106 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared00.fact101 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact31 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared00.fact88 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact32 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared00.fact87 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty Unit := by
  have h74 : Nonempty Unit := inferInstance
  exact h74
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h73 : Nonempty ℝ := condition6
  have _h75 : Nonempty Unit := condition33
  propLogic138 _ _ _ _ _ Shared00.fact66 Shared00.fact91 Shared00.fact64 fact5 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h78 : Nonempty ℝ := condition6
  have _h79 : Nonempty Unit := condition33
  propLogic137 _ _ _ _ _ Shared00.fact120 Shared00.fact84 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact37 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h85 : Nonempty ℝ := condition6
  have _h86 : Nonempty Unit := condition33
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact38 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic108 _ _ _ Shared00.fact121 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact39 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic61 _ _ _ fact37 fact38 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact40 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic108 _ _ _ Shared00.fact103 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic49 _ _ _ fact37 fact40 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic35 _ _ _ Shared00.fact107 Shared00.fact72 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact43 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic139 _ _ _ Shared00.fact114 Shared00.fact75 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h100 : Nonempty ℝ := condition6
  have _h101 : Nonempty Unit := condition33
  propLogic140 _ _ _ _ Shared00.fact66 Shared00.fact73 fact5 («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem fact45 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic35 _ _ _ Shared00.fact113 Shared00.fact79 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact46 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic35 _ _ _ Shared00.fact99 Shared00.fact67 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic8 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact48 : T1Space (ℝ ⊕ Unit) :=
  propLogic139 _ _ _ Shared00.fact118 Shared00.fact82 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact49 : T2Space (ℝ ⊕ Unit) :=
  propLogic139 _ _ _ Shared00.fact117 Shared00.fact81 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem fact50 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic108 _ _ _ Shared00.fact90 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact51 : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic139 _ _ _ Shared00.fact112 Shared00.fact74 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact52 : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogic108 _ _ _ Shared00.fact105 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem fact53 : T0Space (ℝ ⊕ Unit) :=
  propLogic139 _ _ _ Shared00.fact119 Shared00.fact80 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact56 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic68 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact57 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic68 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic67 _ _ _ fact58 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact60 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
private theorem fact61 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact62 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
private theorem fact63 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
private theorem fact64 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact65 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogic5 _ _ _ fact62 fact64 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact66 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic5 _ _ _ Shared01.fact1 Shared01.fact2 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h140 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition68 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h142 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h142
private theorem fact69 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h141 : Nontrivial TopologyByExample.RealProjectivePlane := condition67
  have _h143 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition68
  propLogic116 _ _ _ _ _ fact61 Shared01.fact34 fact65 fact66 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact70 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h146 : Nontrivial TopologyByExample.RealProjectivePlane := condition67
  have _h147 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition68
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ fact61 Shared01.fact34 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact71 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic8 _ _ fact70 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h153 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h153
private theorem fact73 : ¬(PreconnectedSpace (sp0)) :=
  have _h154 : Nonempty TopologyByExample.RealProjectivePlane := condition72
  have _h155 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition68
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
private theorem fact75 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact76 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact77 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic72 _ _ _ fact76 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic61 _ _ _ fact73 fact77 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact79 : ¬(DiscreteTopology (sp0)) :=
  propLogic71 _ _ _ Shared01.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic49 _ _ _ fact73 fact79 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact81 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
private theorem fact82 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact83 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact84 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic14 _ _ _ fact83 Shared01.fact24 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact85 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
private theorem fact86 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact87 : TopologyByExample.OpenOrbitsSpace (sp0) :=
  propLogic69 _ _ _ fact86 Shared01.fact28 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact88 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
private theorem fact89 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact90 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h181 : Nontrivial TopologyByExample.RealProjectivePlane := condition67
  have _h182 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition68
  propLogic63 _ _ _ _ fact61 Shared01.fact34 fact89 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact91 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) :=
  propLogic14 _ _ _ fact85 Shared01.fact30 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact92 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact93 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic14 _ _ _ fact92 Shared01.fact19 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact94 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact71 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact95 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact96 : T1Space (sp0) :=
  propLogic69 _ _ _ fact95 Shared01.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact97 : T2Space (sp0) :=
  propLogic69 _ _ _ fact64 Shared01.fact2 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact98 : CompactSpace (sp0) :=
  propLogic69 _ _ _ fact62 Shared01.fact1 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic71 _ _ _ Shared01.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact100 : ¬(Finite (sp0)) :=
  propLogic71 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact101 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
private theorem fact102 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic35 _ _ _ fact101 fact62 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact103 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic35 _ _ _ fact102 fact92 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact104 : T0Space (sp0) :=
  propLogic69 _ _ _ fact103 Shared01.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact105 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic16 _ _ _ fact81 fact58 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact107 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact58 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact108 : ¬(Countable TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact74 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact109 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ _ fact82 fact108 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic141 _ _ _ _ _ fact61 fact62 fact64 fact85 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact111 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem fact112 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ fact111 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact113 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane) :=
  propLogic81 _ _ _ _ fact102 fact92 fact112 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact114 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact115 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h226 : Nonempty TopologyByExample.RealProjectivePlane := condition72
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic39 _ _ _ fact89 fact115 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact117 : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact8, fact9, fact10, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact11, fact25, fact14, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact13) (dec_false fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact11) (dec_true fact25) (dec_false fact14) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, fact27, realises17⟩
-- 00000100001111101100100: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (T1Space (ℝ ⊕ Unit)) ∧ (T2Space (ℝ ⊕ Unit)) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit)) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(Finite (ℝ ⊕ Unit))) := ⟨fact28, fact29, fact30, fact31, fact32, fact34, fact35, fact36, fact39, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact37, fact51, fact40, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  Core.mk_realises 1276960 (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_false fact47) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact37) (dec_true fact51) (dec_false fact40) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, fact53, realises19⟩
-- 00000100001111101110000: sum(real-projective-plane, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact54, fact55, fact56, fact57, fact59, fact69, fact70, fact71, fact78, fact80, fact84, fact87, fact90, fact91, fact93, fact94, fact96, fact97, fact98, fact73, fact99, fact79, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (490528 : Nat).testBit i.val) :=
  Core.mk_realises 490528 (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact78) (dec_false fact80) (dec_true fact84) (dec_true fact87) (dec_true fact90) (dec_true fact91) (dec_true fact93) (dec_false fact94) (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_false fact73) (dec_false fact99) (dec_false fact79) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (490528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact104, realises73⟩
-- 00000111101111101111100: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (T1Space TopologyByExample.RealProjectivePlane) ∧ (T2Space TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(Finite TopologyByExample.RealProjectivePlane)) := ⟨fact106, fact107, fact109, fact105, fact58, fact65, fact82, fact81, fact110, fact113, fact83, fact86, fact89, fact85, fact92, fact116, fact95, fact64, fact62, fact61, fact63, fact112, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  Core.mk_realises 2063840 (dec_false fact106) (dec_false fact107) (dec_false fact109) (dec_false fact105) (dec_false fact58) (dec_true fact65) (dec_true fact82) (dec_true fact81) (dec_true fact110) (dec_false fact113) (dec_true fact83) (dec_true fact86) (dec_true fact89) (dec_true fact85) (dec_true fact92) (dec_false fact116) (dec_true fact95) (dec_true fact64) (dec_true fact62) (dec_true fact61) (dec_true fact63) (dec_false fact112) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, fact103, realises74⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
