/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
import TopologyByExample.Slices.PolishSpaces.WitnessShared02
import TopologyByExample.Slices.PolishSpaces.WitnessShared03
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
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
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev sp1 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp2 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev sp5 := (TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp6 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp8 := TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)
private noncomputable abbrev sp9 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)
private noncomputable abbrev sp10 := (TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp11 := (ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev sp12 := (ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp13 := (Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev sp14 := (ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h3 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℕ → ℕ) := by
  have h6 : Nonempty (ℕ → ℕ) := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.RSWSpace := by
  have h8 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h7 : Nonempty (ℕ → ℕ) := condition1
  let : Nonempty (ℕ → ℕ) := h7
  have h9 : Nonempty TopologyByExample.RSWSpace := condition2
  let : Nonempty TopologyByExample.RSWSpace := h9
  have h5 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := by
  have h4 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h4
  have h10 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h10
  have h2 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty (ℕ → Bool) := by
  have h13 : Nonempty (ℕ → Bool) := inferInstance
  exact h13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h14 : Nonempty (ℕ → Bool) := condition5
  let : Nonempty (ℕ → Bool) := h14
  have h12 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h12
private theorem fact7 : ¬(PreconnectedSpace (sp0)) :=
  have _h11 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  have _h15 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic64 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact8 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h18 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  have _h19 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact9 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact441 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact10 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact11 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic69 _ _ _ Shared02.fact438 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact13 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic68 _ _ _ Shared02.fact455 Shared01.fact439 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact14 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact452 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact15 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact456 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact16 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact459 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact447 («conditional_rule.sum-scattered» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact18 : ¬(DiscreteTopology (sp0)) :=
  propLogic69 _ _ _ Shared02.fact430 («conditional_rule.sum-discrete» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact19 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic67 _ _ _ Shared01.fact437 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact20 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact8 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact21 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact22 : ¬(CompactSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact405 («conditional_rule.sum-compact» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact23 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact440 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact24 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact451 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic67 _ _ _ Shared01.fact436 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact26 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic107 _ _ _ Shared02.fact439 Shared01.fact434 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h58 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  have _h59 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic214 _ _ _ _ _ Shared02.fact440 Shared01.fact435 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact29 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic215 _ _ _ _ _ _ _ _ _ _ Shared02.fact450 Shared01.fact438 Shared02.fact442 Shared01.fact435 Shared02.fact414 («conditional_rule.sum-nlc-lc-symmetry» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact30 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic136 _ _ _ Shared02.fact446 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact32 : SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic63 _ _ _ Shared02.fact351 Shared02.fact536 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : SecondCountableTopology (sp0) :=
  propLogic68 _ _ _ Shared02.fact449 fact32 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact34 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic69 _ _ _ Shared02.fact431 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h76 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h69 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact33 fact34 h76
  exact h69
private theorem fact36 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact429 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact37 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact433 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact38 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact422 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact39 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact458 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic68 _ _ _ Shared02.fact408 Shared01.fact433 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact41 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic68 _ _ _ Shared02.fact450 Shared01.fact438 («conditional_rule.sum-separable» (X := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact42 : ¬(PreconnectedSpace (sp3)) :=
  have _h90 : Nonempty (ℕ → Bool) := condition5
  have _h91 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact43 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h94 : Nonempty (ℕ → Bool) := condition5
  have _h95 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact44 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic182 _ _ _ Shared03.fact413 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact45 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic183 _ _ _ Shared02.fact438 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact47 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact48 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic181 _ _ _ Shared02.fact398 Shared02.fact455 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact49 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact452 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact50 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact456 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact459 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic182 _ _ _ Shared02.fact385 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact53 : ¬(DiscreteTopology (sp3)) :=
  propLogic182 _ _ _ Shared02.fact347 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact54 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic181 _ _ _ Shared01.fact51 Shared02.fact445 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact55 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact56 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact57 : ¬(CompactSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact405 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact58 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact440 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact59 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact451 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact60 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic182 _ _ _ Shared02.fact379 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact61 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic216 _ _ _ Shared02.fact366 Shared02.fact439 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h134 : Nonempty (ℕ → Bool) := condition5
  have _h135 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  propLogic205 _ _ _ _ _ Shared02.fact395 Shared02.fact452 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact64 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic217 _ _ _ _ _ _ _ _ _ _ Shared03.fact418 Shared02.fact450 Shared03.fact409 Shared02.fact442 Shared02.fact414 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact65 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic212 _ _ _ Shared02.fact383 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact67 : SecondCountableTopology (sp3) :=
  propLogic181 _ _ _ Shared02.fact351 Shared02.fact449 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact68 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic183 _ _ _ Shared02.fact431 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h150 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h145 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact67 fact68 h150
  exact h145
private theorem fact70 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact429 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact71 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact433 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact72 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact422 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact73 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic183 _ _ _ Shared02.fact458 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact397 Shared02.fact408 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact75 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic181 _ _ _ Shared03.fact418 Shared02.fact450 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition76 : Nonempty ℕ := by
  have h166 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h166
  have h165 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h166
    exact (inferInstance))
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h167 : Nonempty ℕ := condition76
  let : Nonempty ℕ := h167
  have h164 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h164
private theorem fact78 : ¬(PreconnectedSpace (sp1)) :=
  have _h168 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition77
  have _h169 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact79 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h172 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition77
  have _h173 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact80 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact441 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact82 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic67 _ _ _ Shared02.fact438 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact84 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact457 Shared02.fact455 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact85 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact452 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact86 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact456 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact459 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact88 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact447 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact89 : ¬(DiscreteTopology (sp1)) :=
  propLogic67 _ _ _ Shared02.fact430 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact90 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact448 Shared02.fact445 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact91 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact92 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact93 : ¬(CompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact405 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact94 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact440 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact95 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact451 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact96 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared03.fact444 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact97 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic189 _ _ _ Shared03.fact434 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h212 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition77
  have _h213 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := condition4
  propLogic218 _ _ _ _ _ Shared03.fact453 Shared02.fact452 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic219 _ _ _ _ _ _ _ Shared03.fact437 Shared02.fact449 Shared03.fact449 Shared03.fact428 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact102 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic108 _ _ _ Shared02.fact446 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact103 : SecondCountableTopology (sp1) :=
  propLogic68 _ _ _ Shared03.fact437 Shared02.fact449 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic67 _ _ _ Shared02.fact431 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h228 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h223 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact103 fact104 h228
  exact h223
private theorem fact106 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact429 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact107 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact433 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact108 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact422 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact109 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared02.fact458 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact110 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact425 Shared02.fact408 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact111 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact450 Shared02.fact450 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.CompleteErdos := by
  have h242 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h242
private theorem fact113 : ¬(PreconnectedSpace (sp10)) :=
  have _h243 : Nonempty TopologyByExample.CompleteErdos := condition112
  have _h244 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition77
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact114 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h247 : Nonempty TopologyByExample.CompleteErdos := condition112
  have _h248 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition77
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact115 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact116 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact117 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
private theorem fact118 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact119 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic88 _ _ _ fact116 fact118 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
private theorem fact120 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic182 _ _ _ fact119 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact121 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact113 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact122 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact123 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact124 : TopologyByExample.TotallyPathDisconnectedSpace (sp10) :=
  propLogic181 _ _ _ fact123 Shared03.fact457 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact125 : TotallyDisconnectedSpace (sp10) :=
  propLogic181 _ _ _ fact116 Shared03.fact453 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact126 : TotallySeparatedSpace (sp10) :=
  propLogic181 _ _ _ fact115 Shared03.fact458 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic182 _ _ _ fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact128 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact129 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact130 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic12 _ _ _ fact129 fact117 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic182 _ _ _ fact130 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact132 : ¬(DiscreteTopology (sp10)) :=
  propLogic182 _ _ _ fact118 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact133 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.CompleteErdos)))
private theorem fact134 : TopologyByExample.PunctiformSpace (sp10) :=
  propLogic181 _ _ _ fact133 Shared03.fact448 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact135 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)))
private theorem fact136 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic181 _ _ _ fact135 Shared03.fact431 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact137 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact138 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact139 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
private theorem fact140 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact141 : ¬(CompactSpace (sp10)) :=
  propLogic182 _ _ _ fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact142 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
private theorem fact143 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  have _h299 : Nonempty TopologyByExample.CompleteErdos := condition112
  propLogic109 _ _ fact142 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact144 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact145 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic182 _ _ _ fact144 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact146 : ¬(SigmaCompactSpace (sp10)) :=
  propLogic182 _ _ _ fact139 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic183 _ _ _ Shared03.fact444 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact148 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic184 _ _ _ Shared03.fact434 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h310 : Nonempty TopologyByExample.CompleteErdos := condition112
  have _h311 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition77
  propLogic185 _ _ _ _ _ fact144 Shared03.fact440 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact151 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact152 : SecondCountableTopology TopologyByExample.CompleteErdos :=
  propLogic13 _ _ _ fact129 fact151 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact153 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic162 _ _ _ _ _ _ _ fact152 Shared03.fact437 Shared03.fact449 Shared03.fact428 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact154 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact155 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_rigid
private theorem fact156 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic212 _ _ _ fact155 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact157 : SecondCountableTopology (sp10) :=
  propLogic181 _ _ _ fact152 Shared03.fact437 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact158 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
private theorem fact159 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic182 _ _ _ fact158 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h328 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h323 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact157 fact159 h328
  exact h323
private theorem fact161 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
private theorem fact162 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic181 _ _ _ fact161 Shared03.fact427 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact163 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact164 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic181 _ _ _ fact163 Shared03.fact430 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact165 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
private theorem fact166 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ _ _ fact163 fact152 fact165 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact167 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic181 _ _ _ fact166 Shared03.fact426 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact168 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact169 : T2Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
private theorem fact170 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic1 _ _ _ fact168 fact169 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact171 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic17 _ _ _ fact170 fact163 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact172 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic181 _ _ _ fact171 Shared03.fact459 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic181 _ _ _ fact128 Shared03.fact425 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact174 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic181 _ _ _ fact151 Shared03.fact450 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition175 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h356 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition176 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h358 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h358
private theorem fact177 : ¬(PreconnectedSpace (sp2)) :=
  have _h357 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition175
  have _h359 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact178 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h362 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition175
  have _h363 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact179 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact180 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ Shared01.fact392 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact181 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact182 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact183 : CompactSpace (sp2) :=
  propLogic68 _ _ _ Shared01.fact380 Shared01.fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic6 _ _ Shared01.fact416 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic105 _ _ _ Shared01.fact421 Shared01.fact416 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact188 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic155 _ _ _ _ _ Shared01.fact380 Shared01.fact79 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact189 : ¬(PreconnectedSpace (sp12)) :=
  have _h386 : Nonempty ℕ := condition76
  have _h387 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact190 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h390 : Nonempty ℕ := condition76
  have _h391 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact191 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic220 _ _ _ Shared02.fact529 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact192 : ¬(LocallyConnectedSpace (sp12)) :=
  propLogic67 _ _ _ fact191 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact193 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact194 : ¬(TopologyByExample.HasCountableDispersionSet (sp12)) :=
  propLogic67 _ _ _ Shared01.fact98 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact195 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic7 _ _ fact194 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp12)))
private theorem fact196 : TopologyByExample.TotallyPathDisconnectedSpace (sp12) :=
  propLogic68 _ _ _ Shared03.fact456 Shared01.fact109 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact197 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic32 _ _ Shared01.fact97 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact198 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic67 _ _ _ fact197 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact199 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic32 _ _ Shared01.fact348 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact200 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic67 _ _ _ fact199 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact201 : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic32 _ _ Shared01.fact350 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact202 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic67 _ _ _ fact201 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic26 _ _ Shared01.fact328 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic67 _ _ _ fact203 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic26 _ _ Shared01.fact328 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact206 : ¬(DiscreteTopology (sp12)) :=
  propLogic67 _ _ _ fact205 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact207 : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic30 _ _ Shared01.fact343 («conditional_rule.countable-power-punctiform-reflection» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact208 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic67 _ _ _ fact207 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact209 : ¬(ContractibleSpace (sp12)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact210 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact211 : ¬(CompactSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : LocallyCompactSpace (sp12) :=
  propLogic68 _ _ _ Shared03.fact96 Shared01.fact103 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : SigmaCompactSpace (sp12) :=
  propLogic68 _ _ _ Shared03.fact451 Shared01.fact107 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic29 _ _ Shared02.fact524 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h443 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  propLogic14 _ _ fact214 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic67 _ _ _ fact215 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : TopologyByExample.HasIsolatedPoint (sp12) :=
  propLogic189 _ _ _ Shared03.fact433 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h449 : Nonempty ℕ := condition76
  have _h450 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  propLogic221 _ _ _ Shared03.fact94 fact191 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact220 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic23 _ _ Shared01.fact327 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic2 _ _ _ _ _ _ Shared01.fact83 Shared01.fact106 fact220 Shared01.fact103 fact191 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp12)) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared01.fact106 Shared03.fact85 Shared01.fact100 fact221 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact224 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic108 _ _ _ Shared01.fact104 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : SecondCountableTopology (sp12) :=
  propLogic68 _ _ _ Shared03.fact436 Shared01.fact88 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic223 _ _ _ Shared01.fact97 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic67 _ _ _ fact226 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h471 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h464 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact225 fact227 h471
  exact h464
private theorem fact229 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) :=
  propLogic67 _ _ _ Shared01.fact95 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.FiniteDimensionalSpace (sp12)) :=
  propLogic67 _ _ _ Shared01.fact94 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TopologyByExample.CountableDimensionalSpace (sp12)) :=
  propLogic67 _ _ _ Shared01.fact90 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12)) :=
  propLogic67 _ _ _ Shared01.fact89 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic68 _ _ _ Shared03.fact424 Shared01.fact83 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic68 _ _ _ Shared03.fact131 Shared01.fact106 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition235 : Nonempty Bool := by
  have h487 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h487
  have h486 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h487
    exact (inferInstance))
  exact h486
private theorem fact236 : ¬(PreconnectedSpace (sp9)) :=
  have _h485 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h488 : Nonempty Bool := condition235
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact237 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h491 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h492 : Nonempty Bool := condition235
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact238 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic38 _ _ _ fact191 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact240 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic38 _ _ _ Shared01.fact98 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact242 : TopologyByExample.TotallyPathDisconnectedSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact109 Shared02.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact243 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic38 _ _ _ fact197 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact244 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic38 _ _ _ fact199 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic38 _ _ _ fact201 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact246 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic38 _ _ _ fact203 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact247 : ¬(DiscreteTopology (sp9)) :=
  propLogic38 _ _ _ fact205 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic38 _ _ _ fact207 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact249 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact250 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact236 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact251 : CompactSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact79 Shared03.fact392 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact252 : LocallyCompactSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact103 Shared03.fact408 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact253 : SigmaCompactSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact107 Shared03.fact421 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic38 _ _ _ fact215 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact255 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic65 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h531 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h532 : Nonempty Bool := condition235
  propLogic152 _ _ _ fact191 Shared01.fact226 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ Shared01.fact106 Shared03.fact417 Shared01.fact100 Shared03.fact395 fact221 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact104 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h544 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h543 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogic12 (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) fact220 fact191 h544
  exact h543
private theorem fact262 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic159 _ _ _ _ _ Shared01.fact79 Shared03.fact392 fact261 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic38 _ _ _ fact226 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact264 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact95 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact94 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact266 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact90 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact89 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact83 Shared03.fact396 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact269 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact106 Shared03.fact417 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition270 : Nonempty TopologyByExample.MetricFan := by
  have h562 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h562
private theorem fact271 : ¬(PreconnectedSpace (sp6)) :=
  have _h561 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h563 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic48 _ _ _ Shared02.fact292 («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic32 _ _ Shared01.fact329 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h568 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h569 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic38 _ _ _ fact272 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact274 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h572 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h573 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic38 _ _ _ fact191 («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact275 : ¬(Subsingleton (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic7 _ _ fact205 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic151 _ _ _ fact275 Shared02.fact316 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact277 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact276 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact278 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic33 _ _ _ Shared01.fact109 Shared02.fact318 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact279 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h584 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h585 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic38 _ _ _ fact197 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h588 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h589 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic38 _ _ _ fact199 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h592 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h593 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic38 _ _ _ fact201 («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h596 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h597 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic38 _ _ _ fact203 («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact283 : ¬(DiscreteTopology (sp6)) :=
  have _h600 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic42 _ _ fact205 («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact284 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h603 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h604 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ fact207 («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact285 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h607 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h608 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ Shared01.fact98 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact286 : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic30 _ _ Shared01.fact330 («conditional_rule.countable-power-contractible-reflection» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : ¬(ContractibleSpace (sp6)) :=
  propLogic38 _ _ _ fact286 («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact288 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic35 _ _ _ Shared02.fact305 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact289 : ¬(CompactSpace (sp6)) :=
  have _h617 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h618 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic48 _ _ _ Shared02.fact285 («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(LocallyCompactSpace (sp6)) :=
  have _h621 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h622 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic35 _ _ _ Shared02.fact279 («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact291 : SigmaCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared01.fact107 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic52 _ _ _ fact215 Shared02.fact311 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact293 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic38 _ _ _ Shared01.fact100 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact294 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have _h632 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h633 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic48 _ _ _ Shared02.fact284 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact295 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic137 _ _ _ fact294 fact292 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h2 := h2))
private theorem fact296 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact297 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ _ Shared01.fact88 Shared02.fact300 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact298 : T2Space (sp6) :=
  propLogic33 _ _ _ Shared01.fact92 Shared02.fact301 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact299 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic50 _ _ _ _ _ fact291 fact297 fact298 fact290 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp6)))
private theorem fact300 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact296 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact301 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h647 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h648 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ Shared01.fact104 («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact302 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h651 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h652 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic161 _ _ _ _ _ Shared01.fact79 fact261 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h655 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h656 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ fact226 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h659 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h660 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ Shared01.fact95 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact305 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  have _h663 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h664 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ Shared01.fact94 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact306 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  have _h667 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h668 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ Shared01.fact90 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  have _h671 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h672 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic54 _ _ _ Shared01.fact89 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic33 _ _ _ Shared01.fact83 Shared02.fact288 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact309 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic33 _ _ _ Shared01.fact106 Shared02.fact314 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : ¬(PreconnectedSpace (sp7)) :=
  have _h679 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h680 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact311 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h683 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h684 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact312 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic38 _ _ _ fact191 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact314 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic38 _ _ _ Shared01.fact98 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact314 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact316 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact109 Shared02.fact318 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic38 _ _ _ fact197 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic38 _ _ _ fact199 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ fact201 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic38 _ _ _ fact203 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(DiscreteTopology (sp7)) :=
  propLogic38 _ _ _ fact205 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic38 _ _ _ fact207 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact324 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact310 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact325 : ¬(CompactSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact285 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact279 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : SigmaCompactSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact107 Shared02.fact315 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic38 _ _ _ fact215 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic65 _ _ _ Shared02.fact307 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h723 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition176
  have _h724 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic165 _ _ _ _ _ fact197 Shared02.fact317 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact332 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic162 _ _ _ _ _ _ _ Shared01.fact88 Shared02.fact300 Shared02.fact286 Shared02.fact298 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact331 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact334 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic54 _ _ _ Shared01.fact104 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : SecondCountableTopology (sp7) :=
  propLogic63 _ _ _ Shared01.fact88 Shared02.fact300 («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic38 _ _ _ fact226 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h739 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h734 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact335 fact336 h739
  exact h734
private theorem fact338 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic38 _ _ _ Shared01.fact95 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared01.fact94 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared01.fact90 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared01.fact89 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact83 Shared02.fact288 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact106 Shared02.fact314 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic6 _ _ Shared02.fact233 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact345 : BaireSpace TopologyByExample.CountableErdosStar.Space :=
  propLogic3 _ _ Shared02.fact204 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact346 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic96 _ _ _ _ _ Shared02.fact217 Shared02.fact226 fact345 Shared02.fact233 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact347 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CountableErdosStar.Space :=
  propLogic0 _ _ Shared02.fact216 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact348 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CountableErdosStar.Space) :=
  propLogic16 _ _ _ fact347 Shared02.fact231 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition349 : Nonempty Circle := by
  have h763 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition350 : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h765 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h765
private theorem fact351 : ¬(PreconnectedSpace (sp13)) :=
  have _h764 : Nonempty Circle := condition349
  have _h766 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact352 : ¬(TopologyByExample.PathPreconnectedSpace (sp13)) :=
  have _h769 : Nonempty Circle := condition349
  have _h770 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact353 : ¬(LocallyConnectedSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact236 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact354 : ¬(TopologyByExample.BiconnectedSpace (sp13)) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp13)))
private theorem fact355 : T1Space (sp13) :=
  propLogic68 _ _ _ Shared02.fact103 Shared02.fact208 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact105 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact357 : ¬(TopologyByExample.HasDispersionPoint (sp13)) :=
  propLogic19 _ _ _ fact355 fact356 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp13)))
private theorem fact358 : ¬(TotallyDisconnectedSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact104 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact359 : ¬(TotallySeparatedSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact106 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact108 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact101 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact362 : ¬(DiscreteTopology (sp13)) :=
  propLogic69 _ _ _ Shared02.fact82 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact363 : ¬(TopologyByExample.PunctiformSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact99 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact364 : TopologyByExample.HasCountableDispersionSet (sp13) :=
  propLogic68 _ _ _ Shared02.fact90 Shared02.fact209 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact365 : ¬(ContractibleSpace (sp13)) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp13)))
private theorem fact366 : ¬(TopologyByExample.FixedPointProperty (sp13)) :=
  propLogic7 _ _ fact351 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp13)))
private theorem fact367 : ¬(CompactSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact368 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact235 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact369 : ¬(SigmaCompactSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact212 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact98 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact371 : ¬(TopologyByExample.HasIsolatedPoint (sp13)) :=
  propLogic107 _ _ _ Shared02.fact92 Shared02.fact232 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact372 : ¬(TopologyByExample.HomogeneousSpace (sp13)) :=
  have _h811 : Nonempty Circle := condition349
  have _h812 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic221 _ _ _ Shared02.fact95 Shared02.fact236 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact373 : ¬(TopologyByExample.BihomogeneousSpace (sp13)) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp13)))
private theorem fact374 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp13)) :=
  propLogic224 _ _ _ _ _ _ _ _ _ _ Shared02.fact75 Shared02.fact225 Shared02.fact94 Shared02.fact238 fact346 («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact375 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp13)) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp13)))
private theorem fact376 : ¬(TopologyByExample.RigidSpace (sp13)) :=
  propLogic136 _ _ _ Shared02.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact377 : SecondCountableTopology (sp13) :=
  propLogic68 _ _ _ Shared02.fact76 Shared02.fact226 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact378 : ¬(TopologyByExample.EmbeddableInRealLine (sp13)) :=
  propLogic69 _ _ _ Shared02.fact83 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) := by
  have h827 : (SecondCountableTopology (sp13)) → (∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp13)) := by
    clear * -
    let X : Type _ := sp13
    intro h1 h2
    let : SecondCountableTopology (sp13) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp13))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp13))
  have h822 : ¬(∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp13)) (∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) (SecondCountableTopology (sp13)) fact377 fact378 h827
  exact h822
private theorem fact380 : ¬(TopologyByExample.DimAtMostOneSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact211 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact381 : ¬(TopologyByExample.FiniteDimensionalSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact210 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact382 : TopologyByExample.CountableDimensionalSpace (sp13) :=
  propLogic68 _ _ _ Shared02.fact78 Shared02.fact224 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact383 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp13) :=
  propLogic68 _ _ _ Shared02.fact107 Shared02.fact244 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (sp13) :=
  propLogic68 _ _ _ Shared02.fact67 Shared02.fact204 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact385 : TopologicalSpace.SeparableSpace (sp13) :=
  propLogic68 _ _ _ Shared02.fact75 Shared02.fact225 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition386 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h842 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h842
private theorem fact387 : ¬(PreconnectedSpace (sp5)) :=
  have _h841 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  have _h843 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition386
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact388 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h846 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  have _h847 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition386
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact389 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact236 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact390 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact391 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic67 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact392 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact391 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact393 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic68 _ _ _ Shared02.fact242 Shared02.fact542 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact394 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact241 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact243 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact397 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact240 («conditional_rule.sum-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact398 : ¬(DiscreteTopology (sp5)) :=
  propLogic69 _ _ _ Shared02.fact229 («conditional_rule.sum-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact399 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic67 _ _ _ Shared01.fact343 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact400 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact401 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact402 : ¬(CompactSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact403 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact235 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact404 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact212 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact405 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic67 _ _ _ Shared01.fact342 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact406 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic107 _ _ _ Shared02.fact232 Shared02.fact531 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact407 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h886 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  have _h887 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition386
  propLogic214 _ _ _ _ _ Shared02.fact235 Shared02.fact534 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact408 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact409 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic215 _ _ _ _ _ _ _ _ _ _ Shared02.fact225 Shared02.fact538 Shared02.fact238 Shared02.fact534 fact346 («conditional_rule.sum-nlc-lc-symmetry» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact410 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact411 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic136 _ _ _ Shared02.fact239 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact412 : SecondCountableTopology (sp5) :=
  propLogic68 _ _ _ Shared02.fact226 Shared02.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact413 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic69 _ _ _ Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h902 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h897 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact412 fact413 h902
  exact h897
private theorem fact415 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact211 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact416 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact210 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact417 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic68 _ _ _ Shared02.fact224 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact418 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic68 _ _ _ Shared02.fact244 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic68 _ _ _ Shared02.fact204 Shared02.fact526 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact420 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic68 _ _ _ Shared02.fact225 Shared02.fact538 («conditional_rule.sum-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact421 : ¬(PreconnectedSpace (sp4)) :=
  have _h916 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition175
  have _h917 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact422 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h920 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition175
  have _h921 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact423 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact424 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact421 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact425 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact424 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact426 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic63 _ _ _ Shared01.fact394 Shared02.fact242 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact427 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact428 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact430 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact431 : ¬(DiscreteTopology (sp4)) :=
  propLogic38 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact432 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact433 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic63 _ _ _ Shared01.fact411 Shared02.fact209 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact434 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact422 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact435 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact421 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact436 : ¬(CompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact437 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact235 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact438 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact212 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact439 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic38 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact440 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic52 _ _ _ Shared01.fact398 Shared02.fact232 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact441 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h960 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition175
  have _h961 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic225 _ _ _ _ _ Shared01.fact401 Shared02.fact235 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact442 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact441 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact443 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic203 _ _ _ _ _ _ _ _ _ _ Shared01.fact422 Shared02.fact225 Shared01.fact401 Shared02.fact238 Shared00.fact13 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact444 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact442 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact445 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic35 _ _ _ Shared02.fact239 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact446 : SecondCountableTopology (sp4) :=
  propLogic63 _ _ _ Shared01.fact408 Shared02.fact226 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact447 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic38 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h976 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h971 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact446 fact447 h976
  exact h971
private theorem fact449 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact211 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact450 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact210 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact451 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact20 Shared02.fact224 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact452 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact36 Shared02.fact244 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact453 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic63 _ _ _ Shared01.fact382 Shared02.fact204 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact454 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic63 _ _ _ Shared01.fact422 Shared02.fact225 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact455 : ¬(PreconnectedSpace (sp14)) :=
  have _h990 : Nonempty (ℕ → ℕ) := condition1
  have _h991 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic38 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact456 : ¬(TopologyByExample.PathPreconnectedSpace (sp14)) :=
  have _h994 : Nonempty (ℕ → ℕ) := condition1
  have _h995 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic38 _ _ _ Shared02.fact46 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact457 : ¬(LocallyConnectedSpace (sp14)) :=
  have _h998 : Nonempty (ℕ → ℕ) := condition1
  have _h999 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic38 _ _ _ Shared02.fact45 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact458 : ¬(TopologyByExample.BiconnectedSpace (sp14)) :=
  propLogic151 _ _ _ Shared02.fact55 Shared02.fact231 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact459 : ¬(TopologyByExample.HasDispersionPoint (sp14)) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp14)))
private theorem fact460 : TopologyByExample.TotallyPathDisconnectedSpace (sp14) :=
  propLogic33 _ _ _ Shared02.fact59 Shared02.fact242 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact461 : ¬(TotallyDisconnectedSpace (sp14)) :=
  have _h1008 : Nonempty (ℕ → ℕ) := condition1
  have _h1009 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic48 _ _ _ Shared02.fact241 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact462 : ¬(TotallySeparatedSpace (sp14)) :=
  have _h1012 : Nonempty (ℕ → ℕ) := condition1
  have _h1013 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic48 _ _ _ Shared02.fact243 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact463 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1016 : Nonempty (ℕ → ℕ) := condition1
  have _h1017 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic48 _ _ _ Shared02.fact245 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact464 : ¬(TopologyByExample.ScatteredSpace (sp14)) :=
  have _h1020 : Nonempty (ℕ → ℕ) := condition1
  have _h1021 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic38 _ _ _ Shared02.fact50 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact465 : ¬(DiscreteTopology (sp14)) :=
  have _h1024 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic42 _ _ Shared02.fact27 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact466 : TopologyByExample.PunctiformSpace (sp14) :=
  propLogic33 _ _ _ Shared02.fact48 Shared02.fact237 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact467 : BaireSpace (ℕ → ℕ) :=
  propLogic3 _ _ Shared02.fact6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact468 : ¬(TopologyByExample.HasCountableDispersionSet (sp14)) :=
  have _h1031 : Nonempty (ℕ → ℕ) := condition1
  have _h1032 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic44 _ _ _ _ _ _ _ _ _ _ _ _ _ fact467 Shared02.fact30 Shared02.fact42 Shared02.fact241 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact469 : ¬(ContractibleSpace (sp14)) :=
  propLogic38 _ _ _ Shared02.fact16 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact470 : ¬(TopologyByExample.FixedPointProperty (sp14)) :=
  propLogic54 _ _ _ Shared02.fact34 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact471 : ¬(CompactSpace (sp14)) :=
  have _h1039 : Nonempty (ℕ → ℕ) := condition1
  have _h1040 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic38 _ _ _ Shared02.fact3 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact472 : ¬(LocallyCompactSpace (sp14)) :=
  have _h1043 : Nonempty (ℕ → ℕ) := condition1
  have _h1044 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic54 _ _ _ Shared02.fact44 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact473 : ¬(SigmaCompactSpace (sp14)) :=
  have _h1047 : Nonempty (ℕ → ℕ) := condition1
  have _h1048 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic38 _ _ _ Shared02.fact54 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact474 : TopologyByExample.NowhereLocallyCompactSpace (sp14) :=
  propLogic118 _ _ _ Shared02.fact41 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact475 : ¬(TopologyByExample.HasIsolatedPoint (sp14)) :=
  propLogic38 _ _ _ Shared02.fact42 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact476 : ¬(TopologyByExample.HomogeneousSpace (sp14)) :=
  have _h1055 : Nonempty (ℕ → ℕ) := condition1
  have _h1056 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared02.fact217 Shared02.fact233 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact477 : ¬(TopologyByExample.BihomogeneousSpace (sp14)) :=
  propLogic6 _ _ fact476 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp14)))
private theorem fact478 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp14)) :=
  have _h1061 : Nonempty (ℕ → ℕ) := condition1
  have _h1062 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic40 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared02.fact53 Shared02.fact217 Shared02.fact226 Shared02.fact233 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact479 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp14)) :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp14)))
private theorem fact480 : ¬(TopologyByExample.RigidSpace (sp14)) :=
  have _h1067 : Nonempty (ℕ → ℕ) := condition1
  have _h1068 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic54 _ _ _ Shared02.fact49 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact481 : SecondCountableTopology (sp14) :=
  propLogic33 _ _ _ Shared02.fact24 Shared02.fact226 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact482 : ¬(TopologyByExample.EmbeddableInRealLine (sp14)) :=
  have _h1074 : Nonempty (ℕ → ℕ) := condition1
  have _h1075 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic35 _ _ _ Shared02.fact227 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(∃ o : LinearOrder (sp14), @OrderTopology (sp14) _ o.toPreorder) := by
  have h1077 : (SecondCountableTopology (sp14)) → (∃ o : LinearOrder (sp14), @OrderTopology (sp14) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp14)) := by
    clear * -
    let X : Type _ := sp14
    intro h1 h2
    let : SecondCountableTopology (sp14) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp14))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp14))
  have h1070 : ¬(∃ o : LinearOrder (sp14), @OrderTopology (sp14) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp14)) (∃ o : LinearOrder (sp14), @OrderTopology (sp14) _ o.toPreorder) (SecondCountableTopology (sp14)) fact481 fact482 h1077
  exact h1070
private theorem fact484 : ¬(TopologyByExample.DimAtMostOneSpace (sp14)) :=
  have _h1079 : Nonempty (ℕ → ℕ) := condition1
  have _h1080 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic35 _ _ _ Shared02.fact211 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact485 : ¬(TopologyByExample.FiniteDimensionalSpace (sp14)) :=
  have _h1083 : Nonempty (ℕ → ℕ) := condition1
  have _h1084 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic35 _ _ _ Shared02.fact210 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact486 : TopologyByExample.CountableDimensionalSpace (sp14) :=
  propLogic33 _ _ _ Shared02.fact21 Shared02.fact224 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact487 : TopologicalSpace.MetrizableSpace (sp14) :=
  propLogic33 _ _ _ Shared02.fact8 Shared02.fact205 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact488 : PerfectlyNormalSpace (sp14) :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp14)))
private theorem fact489 : CompletelyNormalSpace (sp14) :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp14)))
private theorem fact490 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp14) :=
  propLogic57 _ _ _ _ fact481 fact489 fact486 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp14)))
private theorem fact491 : TopologicalSpace.IsCompletelyMetrizableSpace (sp14) :=
  propLogic33 _ _ _ Shared02.fact6 Shared02.fact204 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact492 : TopologicalSpace.SeparableSpace (sp14) :=
  propLogic33 _ _ _ Shared02.fact53 Shared02.fact225 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact493 : ¬(PreconnectedSpace (sp11)) :=
  have _h1101 : Nonempty (ℕ → Bool) := condition5
  have _h1102 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact494 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h1105 : Nonempty (ℕ → Bool) := condition5
  have _h1106 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact495 : ¬(LocallyConnectedSpace (sp11)) :=
  propLogic38 _ _ _ Shared03.fact413 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact496 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic6 _ _ fact493 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact497 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic7 _ _ fact496 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp11)))
private theorem fact498 : TopologyByExample.TotallyPathDisconnectedSpace (sp11) :=
  propLogic63 _ _ _ Shared02.fact398 Shared02.fact242 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact499 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact241 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact500 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact243 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact245 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact502 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic38 _ _ _ Shared02.fact385 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact503 : ¬(DiscreteTopology (sp11)) :=
  propLogic38 _ _ _ Shared02.fact347 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact504 : TopologyByExample.PunctiformSpace (sp11) :=
  propLogic63 _ _ _ Shared01.fact51 Shared02.fact237 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact505 : TopologyByExample.HasCountableDispersionSet (sp11) :=
  propLogic63 _ _ _ Shared02.fact360 Shared02.fact209 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact506 : ¬(ContractibleSpace (sp11)) :=
  propLogic6 _ _ fact494 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact507 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic7 _ _ fact493 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact508 : ¬(CompactSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact509 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact235 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact510 : ¬(SigmaCompactSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact212 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact511 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic38 _ _ _ Shared02.fact379 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact512 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic52 _ _ _ Shared02.fact366 Shared02.fact232 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact513 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h1145 : Nonempty (ℕ → Bool) := condition5
  have _h1146 : Nonempty TopologyByExample.CountableErdosStar.Space := condition350
  propLogic205 _ _ _ _ _ Shared02.fact395 Shared02.fact241 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact514 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact513 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact515 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic207 _ _ _ _ _ _ _ _ _ _ Shared03.fact418 Shared02.fact225 Shared03.fact409 Shared02.fact238 fact346 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact516 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact517 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact383 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact518 : SecondCountableTopology (sp11) :=
  propLogic63 _ _ _ Shared02.fact351 Shared02.fact226 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact519 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic48 _ _ _ Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h1161 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h1156 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact518 fact519 h1161
  exact h1156
private theorem fact521 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact211 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact522 : ¬(TopologyByExample.FiniteDimensionalSpace (sp11)) :=
  propLogic48 _ _ _ Shared02.fact210 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact523 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic63 _ _ _ Shared02.fact334 Shared02.fact224 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact524 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic63 _ _ _ Shared02.fact520 Shared02.fact244 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact525 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic63 _ _ _ Shared03.fact397 Shared02.fact204 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact526 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic63 _ _ _ Shared03.fact418 Shared02.fact225 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact527 : T1Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
private theorem fact528 : TopologyByExample.HasClosedPoint TopologyByExample.CompleteErdos :=
  have _h1178 : Nonempty TopologyByExample.CompleteErdos := condition112
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompleteErdos)))
private theorem fact529 : ¬(PreconnectedSpace (sp8)) :=
  propLogic226 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact13 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact530 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  propLogic159 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact46 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact531 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic159 _ _ _ _ _ Shared01.fact31 fact528 Shared03.fact413 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact532 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact529 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact533 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact532 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact534 : TopologyByExample.TotallyPathDisconnectedSpace (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact398 fact123 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact535 : TotallyDisconnectedSpace (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact395 fact116 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact536 : TotallySeparatedSpace (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact76 fact115 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact537 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic228 _ _ _ _ _ Shared01.fact31 fact528 fact117 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact538 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic159 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact385 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact539 : ¬(DiscreteTopology (sp8)) :=
  propLogic226 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact347 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact540 : TopologyByExample.PunctiformSpace (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact51 fact133 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact541 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact360 fact135 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact542 : ¬(ContractibleSpace (sp8)) :=
  propLogic229 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact16 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact543 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic226 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact26 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact544 : ¬(CompactSpace (sp8)) :=
  propLogic230 _ _ _ _ _ Shared01.fact31 fact528 fact140 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact545 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic228 _ _ _ _ _ Shared01.fact31 fact528 fact144 («conditional_rule.wedge-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact546 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic228 _ _ _ _ _ Shared01.fact31 fact528 fact139 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact547 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic231 _ _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact70 Shared03.fact409 Shared02.fact366 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact548 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
private theorem fact549 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic232 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact366 fact548 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact550 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic233 _ _ _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact70 Shared03.fact409 Shared02.fact366 fact142 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact551 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact550 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact552 : SecondCountableTopology (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact351 fact152 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact553 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic234 _ _ _ _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact70 fact552 Shared03.fact409 Shared02.fact366 fact142 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact554 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact551 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact555 : T2Space (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared01.fact70 fact169 («conditional_rule.wedge-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact556 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic235 _ _ _ _ _ _ fact540 fact555 fact552 fact549 fact547 (fun _ _ _ _ h5 ↦ «conditional_rule.crowded-punctiform-abelian-homeo-implies-nowhere-locally-compact» (X := (sp8)) (h5 := h5))
private theorem fact557 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic7 _ _ fact556 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp8)))
private theorem fact558 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic236 _ _ _ _ _ Shared01.fact31 fact528 fact158 («conditional_rule.wedge-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h1238 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h1235 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact552 fact558 h1238
  exact h1235
private theorem fact560 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic237 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact507 fact161 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact561 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic237 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact510 fact163 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact562 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic237 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact334 fact166 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact563 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared02.fact520 fact171 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact564 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic237 _ _ _ _ _ Shared01.fact31 fact528 Shared03.fact397 fact128 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact565 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic227 _ _ _ _ _ Shared01.fact31 fact528 Shared03.fact418 fact151 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
-- 0000010000000000000000000000000: sum(product(complete-erdos-dispersion-space, product(baire-space, rsw-space)), sum(cantor-set, pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact7, fact8, fact9, fact10, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact11, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact35, fact34, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (32 : Nat).testBit i.val) :=
  Core.mk_realises 32 (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact11) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact35) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact40, fact41⟩, realises5⟩
-- 0000010000010000000000000000000: sum(cantor-set, product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact46, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact69, fact68, fact70, fact71, fact72, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (2080 : Nat).testBit i.val) :=
  Core.mk_realises 2080 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact47) (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact46) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact74, fact75⟩, realises6⟩
-- 0000010000010000000100000000000: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact78, fact79, fact80, fact81, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact82, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact105, fact104, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (526368 : Nat).testBit i.val) :=
  Core.mk_realises 526368 (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_false fact82) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact105) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526368 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact110, fact111⟩, realises26⟩
-- 0000011100011000000100000001111: sum(complete-erdos-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact113, fact114, fact120, fact121, fact122, fact124, fact125, fact126, fact127, fact131, fact132, fact134, fact136, fact137, fact138, fact141, fact145, fact146, fact147, fact148, fact149, fact150, fact153, fact154, fact156, fact160, fact159, fact162, fact164, fact167, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  Core.mk_realises 2013796576 (dec_false fact113) (dec_false fact114) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact131) (dec_false fact132) (dec_true fact134) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact141) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact160) (dec_false fact159) (dec_true fact162) (dec_true fact164) (dec_true fact167) (dec_true fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact173, fact174⟩, realises130⟩
-- 0000010000000001110000000000000: sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact177, fact178, Shared01.fact403, fact179, fact180, Shared01.fact427, Shared01.fact426, Shared01.fact429, Shared01.fact432, Shared01.fact420, Shared01.fact388, Shared01.fact417, Shared01.fact392, fact181, fact182, fact183, Shared01.fact402, Shared01.fact425, Shared01.fact406, Shared01.fact399, fact184, fact185, fact186, fact187, Shared01.fact418, fact188, Shared01.fact390, Shared01.fact385, Shared01.fact391, Shared01.fact384, Shared01.fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (229408 : Nat).testBit i.val) :=
  Core.mk_realises 229408 (dec_false fact177) (dec_false fact178) (dec_false Shared01.fact403) (dec_false fact179) (dec_false fact180) (dec_true Shared01.fact427) (dec_false Shared01.fact426) (dec_false Shared01.fact429) (dec_false Shared01.fact432) (dec_false Shared01.fact420) (dec_false Shared01.fact388) (dec_false Shared01.fact417) (dec_false Shared01.fact392) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_true Shared01.fact402) (dec_true Shared01.fact425) (dec_false Shared01.fact406) (dec_false Shared01.fact399) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false Shared01.fact418) (dec_false fact188) (dec_false Shared01.fact390) (dec_false Shared01.fact385) (dec_false Shared01.fact391) (dec_false Shared01.fact384) (dec_false Shared01.fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared01.fact383, Shared01.fact423⟩, realises197⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact189, fact190, fact192, fact193, fact195, fact196, fact198, fact200, fact202, fact204, fact206, fact208, fact194, fact209, fact210, fact211, fact212, fact213, fact216, fact217, fact218, fact219, fact222, fact223, fact224, fact228, fact227, fact229, fact230, fact231, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_true fact196) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact194) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact228) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720928 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact233, fact234⟩, realises205⟩
-- 0000010000000001110100000000000: sum(countable-power-pseudo-arc, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) := ⟨fact236, fact237, fact238, fact239, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact240, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) = (fun i ↦ (753696 : Nat).testBit i.val) :=
  Core.mk_realises 753696 (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact240) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753696 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact268, fact269⟩, realises206⟩
-- 0000010000000000010000000000000: product(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact271, fact273, fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact295, fact296, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact308, fact309⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact310, fact311, fact312, fact313, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact314, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact337, fact336, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact314) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact337) (dec_false fact336) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact342, fact343⟩, realises208⟩
-- 1001110000011010001000000000011: countable-dimensional-erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (PreconnectedSpace TopologyByExample.CountableErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CountableErdosStar.Space, @OrderTopology TopologyByExample.CountableErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableErdosStar.Space)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) := ⟨Shared02.fact217, Shared02.fact222, Shared02.fact236, Shared02.fact203, Shared02.fact202, Shared02.fact242, Shared02.fact241, Shared02.fact243, Shared02.fact245, Shared02.fact240, Shared02.fact229, Shared02.fact237, Shared02.fact209, Shared02.fact223, Shared02.fact216, Shared02.fact213, Shared02.fact235, Shared02.fact212, Shared02.fact238, Shared02.fact232, Shared02.fact233, fact344, fact346, fact348, Shared02.fact239, Shared02.fact228, Shared02.fact227, Shared02.fact211, Shared02.fact210, Shared02.fact224, Shared02.fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow (TopologyByExample.CountableErdosStar.Space) = (fun i ↦ (1610897465 : Nat).testBit i.val) :=
  Core.mk_realises 1610897465 (dec_true Shared02.fact217) (dec_false Shared02.fact222) (dec_false Shared02.fact236) (dec_true Shared02.fact203) (dec_true Shared02.fact202) (dec_true Shared02.fact242) (dec_false Shared02.fact241) (dec_false Shared02.fact243) (dec_false Shared02.fact245) (dec_false Shared02.fact240) (dec_false Shared02.fact229) (dec_true Shared02.fact237) (dec_true Shared02.fact209) (dec_false Shared02.fact223) (dec_true Shared02.fact216) (dec_false Shared02.fact213) (dec_false Shared02.fact235) (dec_false Shared02.fact212) (dec_true Shared02.fact238) (dec_false Shared02.fact232) (dec_false Shared02.fact233) (dec_false fact344) (dec_false fact346) (dec_false fact348) (dec_false Shared02.fact239) (dec_false Shared02.fact228) (dec_false Shared02.fact227) (dec_false Shared02.fact211) (dec_false Shared02.fact210) (dec_true Shared02.fact224) (dec_true Shared02.fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610897465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableErdosStar.Space), inferInstance, ⟨Shared02.fact204, Shared02.fact225⟩, realises234⟩
-- 0000000000001000000000000000011: sum(circle, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨fact351, fact352, fact353, fact354, fact357, fact356, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact379, fact378, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610616832 : Nat).testBit i.val) :=
  Core.mk_realises 1610616832 (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact357) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact379) (dec_false fact378) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610616832 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨fact384, fact385⟩, realises242⟩
-- 0000010000000000000000000000011: sum(countable-dimensional-erdos-star, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact387, fact388, fact389, fact390, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact391, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact414, fact413, fact415, fact416, fact417, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (1610612768 : Nat).testBit i.val) :=
  Core.mk_realises 1610612768 (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact391) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact414) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact419, fact420⟩, realises246⟩
-- 0000010000001000000000000000011: sum(arcless-hereditarily-decomposable-continuum, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact448, fact447, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610616864 : Nat).testBit i.val) :=
  Core.mk_realises 1610616864 (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact448) (dec_false fact447) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_true fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610616864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨fact453, fact454⟩, realises249⟩
-- 0000010000010000001000000000011: product(baire-space, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) := ⟨fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact483, fact482, fact484, fact485, fact486, fact490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610876960 : Nat).testBit i.val) :=
  Core.mk_realises 1610876960 (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact483) (dec_false fact482) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_true fact490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610876960 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨fact491, fact492⟩, realises251⟩
-- 0000010000011000000000000000011: sum(cantor-set, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact520, fact519, fact521, fact522, fact523, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610618912 : Nat).testBit i.val) :=
  Core.mk_realises 1610618912 (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact520) (dec_false fact519) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_true fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610618912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨fact525, fact526⟩, realises252⟩
-- 0000011100011000000000000001111: wedge(cantor-set, complete-erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) := ⟨fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact549, fact550, fact551, fact553, fact554, fact557, fact559, fact558, fact560, fact561, fact562, fact563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)) = (fun i ↦ (2013272288 : Nat).testBit i.val) :=
  Core.mk_realises 2013272288 (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact553) (dec_false fact554) (dec_false fact557) (dec_false fact559) (dec_false fact558) (dec_true fact560) (dec_true fact561) (dec_true fact562) (dec_true fact563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)), inferInstance, ⟨fact564, fact565⟩, realises258⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
