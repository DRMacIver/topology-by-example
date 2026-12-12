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
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
private theorem fact0 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ Shared03.fact60 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ Shared03.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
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
  propLogic136 _ _ _ _ _ Shared03.fact41 Shared03.fact47 Shared00.fact88 Shared00.fact96 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h19 : Nonempty ℕ := condition5
  have _h20 : Nonempty unitInterval := condition6
  propLogic137 _ _ _ _ _ Shared03.fact69 Shared00.fact103 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact10 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h26 : Nonempty ℕ := condition5
  have _h27 : Nonempty unitInterval := condition6
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact11 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared00.fact104 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic60 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact13 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared00.fact92 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic48 _ _ _ fact10 fact13 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic32 _ _ _ Shared03.fact55 Shared00.fact93 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ Shared00.fact99 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact17 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h41 : Nonempty ℕ := condition5
  have _h42 : Nonempty unitInterval := condition6
  propLogic138 _ _ _ _ Shared03.fact41 Shared00.fact97 Shared00.fact96 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact18 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ ⊕ unitInterval)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact62 Shared00.fact101 Shared03.fact41 Shared00.fact96 Shared00.fact91 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic9 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact21 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic140 _ _ _ Shared03.fact65 Shared00.fact94 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact22 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic140 _ _ _ Shared03.fact64 Shared00.fact87 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact23 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic107 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact24 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic140 _ _ _ Shared03.fact57 Shared00.fact86 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact25 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic107 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact26 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic140 _ _ _ Shared03.fact63 Shared00.fact102 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared03.fact60 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared03.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact29 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact31 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ Shared00.fact40 Shared00.fact43 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty ℝ := by
  have h75 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h75
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h76 : Nonempty ℝ := condition33
  have _h77 : Nonempty ℕ := condition5
  propLogic78 _ _ _ _ _ Shared03.fact41 Shared00.fact32 Shared03.fact47 fact32 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h80 : Nonempty ℝ := condition33
  have _h81 : Nonempty ℕ := condition5
  propLogic141 _ _ _ _ _ Shared00.fact62 Shared03.fact69 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic9 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact37 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h87 : Nonempty ℝ := condition33
  have _h88 : Nonempty ℕ := condition5
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact38 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact63 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact39 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic60 _ _ _ fact37 fact38 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact40 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact43 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact37 fact40 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact47 Shared03.fact55 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact43 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact54 Shared03.fact59 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact44 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic72 _ _ _ Shared00.fact48 Shared03.fact56 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact45 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact53 Shared03.fact58 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact46 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic1 _ _ _ fact46 Shared03.fact51 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic9 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact49 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact60 Shared03.fact65 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact50 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact59 Shared03.fact64 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact51 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic70 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact52 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact52 Shared03.fact57 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact53 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic70 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact54 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact61 Shared03.fact63 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ Shared00.fact56 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact56 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ Shared00.fact46 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ Shared00.fact41 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact58 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ Shared00.fact29 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ Shared00.fact28 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nonempty Unit := by
  have h133 : Nonempty Unit := inferInstance
  exact h133
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h132 : Nonempty ℝ := condition33
  have _h134 : Nonempty Unit := condition60
  propLogic136 _ _ _ _ _ Shared00.fact7 Shared00.fact32 Shared00.fact5 fact32 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h137 : Nonempty ℝ := condition33
  have _h138 : Nonempty Unit := condition60
  propLogic141 _ _ _ _ _ Shared00.fact62 Shared00.fact25 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic9 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact64 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h144 : Nonempty ℝ := condition33
  have _h145 : Nonempty Unit := condition60
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact65 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic107 _ _ _ Shared00.fact63 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ fact64 fact65 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact67 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic107 _ _ _ Shared00.fact43 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic48 _ _ _ fact64 fact67 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic32 _ _ _ Shared00.fact47 Shared00.fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact70 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic140 _ _ _ Shared00.fact54 Shared00.fact16 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact71 : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h159 : Nonempty ℝ := condition33
  have _h160 : Nonempty Unit := condition60
  propLogic138 _ _ _ _ Shared00.fact7 Shared00.fact14 fact32 («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic32 _ _ _ Shared00.fact53 Shared00.fact20 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact73 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic32 _ _ _ fact46 Shared00.fact8 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic9 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact75 : T1Space (ℝ ⊕ Unit) :=
  propLogic140 _ _ _ Shared00.fact60 Shared00.fact23 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact76 : T2Space (ℝ ⊕ Unit) :=
  propLogic140 _ _ _ Shared00.fact59 Shared00.fact22 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem fact77 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic107 _ _ _ Shared00.fact31 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact78 : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic140 _ _ _ Shared00.fact52 Shared00.fact15 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact79 : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogic107 _ _ _ Shared00.fact45 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem fact80 : T0Space (ℝ ⊕ Unit) :=
  propLogic140 _ _ _ Shared00.fact61 Shared00.fact21 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem fact81 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact82 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic80 _ _ _ _ Shared00.fact58 fact46 Shared00.fact43 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
private theorem fact83 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic67 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact84 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic67 _ _ _ Shared01.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact85 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic67 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact86 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic67 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact87 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
private theorem fact88 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ fact87 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact89 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
private theorem fact90 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact91 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
private theorem fact92 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
private theorem fact93 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact94 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogic12 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact95 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic12 _ _ _ Shared01.fact1 Shared01.fact2 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h201 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h203 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h203
private theorem fact98 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h202 : Nontrivial TopologyByExample.RealProjectivePlane := condition96
  have _h204 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition97
  propLogic115 _ _ _ _ _ fact90 Shared01.fact34 fact94 fact95 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h207 : Nontrivial TopologyByExample.RealProjectivePlane := condition96
  have _h208 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition97
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ fact90 Shared01.fact34 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h214 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h214
private theorem fact102 : ¬(PreconnectedSpace (sp0)) :=
  have _h215 : Nonempty TopologyByExample.RealProjectivePlane := condition101
  have _h216 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition97
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
private theorem fact104 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact105 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic71 _ _ _ fact105 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact107 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic60 _ _ _ fact102 fact106 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact108 : ¬(DiscreteTopology (sp0)) :=
  propLogic70 _ _ _ Shared01.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact109 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic48 _ _ _ fact102 fact108 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact110 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
private theorem fact111 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact112 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact113 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic1 _ _ _ fact112 Shared01.fact24 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact114 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
private theorem fact115 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : TopologyByExample.OpenOrbitsSpace (sp0) :=
  propLogic68 _ _ _ fact115 Shared01.fact28 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact117 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
private theorem fact118 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact119 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h242 : Nontrivial TopologyByExample.RealProjectivePlane := condition96
  have _h243 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition97
  propLogic62 _ _ _ _ fact90 Shared01.fact34 fact118 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact120 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) :=
  propLogic1 _ _ _ fact114 Shared01.fact30 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact121 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact122 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic1 _ _ _ fact121 Shared01.fact19 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact124 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact125 : T1Space (sp0) :=
  propLogic68 _ _ _ fact124 Shared01.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact126 : T2Space (sp0) :=
  propLogic68 _ _ _ fact93 Shared01.fact2 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact127 : CompactSpace (sp0) :=
  propLogic68 _ _ _ fact91 Shared01.fact1 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact128 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic70 _ _ _ Shared01.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact129 : ¬(Finite (sp0)) :=
  propLogic70 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact130 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
private theorem fact131 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic32 _ _ _ fact130 fact91 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact132 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic32 _ _ _ fact131 fact121 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact133 : T0Space (sp0) :=
  propLogic68 _ _ _ fact132 Shared01.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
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
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨fact27, fact28, fact29, fact30, fact31, fact34, fact35, fact36, fact39, fact41, fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact50, fact51, fact37, fact52, fact40, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_true fact45) (dec_true fact47) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact37) (dec_true fact52) (dec_false fact40) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, fact54, realises17⟩
-- 00000100001111101100100: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (T1Space (ℝ ⊕ Unit)) ∧ (T2Space (ℝ ⊕ Unit)) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit)) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(Finite (ℝ ⊕ Unit))) := ⟨fact55, fact56, fact57, fact58, fact59, fact61, fact62, fact63, fact66, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact64, fact78, fact67, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  Core.mk_realises 1276960 (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact66) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_false fact77) (dec_false fact64) (dec_true fact78) (dec_false fact67) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, fact80, realises19⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared00.fact56, Shared00.fact46, Shared00.fact41, Shared00.fact29, Shared00.fact28, Shared00.fact32, Shared00.fact40, Shared00.fact27, fact81, fact82, Shared00.fact47, Shared00.fact54, Shared00.fact48, Shared00.fact53, fact46, Shared00.fact26, Shared00.fact60, Shared00.fact59, Shared00.fact31, Shared00.fact35, Shared00.fact52, Shared00.fact43, Shared00.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared00.fact56) (dec_false Shared00.fact46) (dec_false Shared00.fact41) (dec_false Shared00.fact29) (dec_false Shared00.fact28) (dec_true Shared00.fact32) (dec_true Shared00.fact40) (dec_true Shared00.fact27) (dec_true fact81) (dec_false fact82) (dec_true Shared00.fact47) (dec_true Shared00.fact54) (dec_false Shared00.fact48) (dec_true Shared00.fact53) (dec_true fact46) (dec_true Shared00.fact26) (dec_true Shared00.fact60) (dec_true Shared00.fact59) (dec_false Shared00.fact31) (dec_true Shared00.fact35) (dec_true Shared00.fact52) (dec_false Shared00.fact43) (dec_false Shared00.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared00.fact61, realises27⟩
-- 00000100001111101110000: sum(real-projective-plane, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact83, fact84, fact85, fact86, fact88, fact98, fact99, fact100, fact107, fact109, fact113, fact116, fact119, fact120, fact122, fact123, fact125, fact126, fact127, fact102, fact128, fact108, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (490528 : Nat).testBit i.val) :=
  Core.mk_realises 490528 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact107) (dec_false fact109) (dec_true fact113) (dec_true fact116) (dec_true fact119) (dec_true fact120) (dec_true fact122) (dec_false fact123) (dec_true fact125) (dec_true fact126) (dec_true fact127) (dec_false fact102) (dec_false fact128) (dec_false fact108) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (490528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact133, realises73⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
