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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
private noncomputable abbrev sp0 := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev sp1 := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev sp2 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))
private noncomputable abbrev sp6 := (TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp7 := (TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)
private noncomputable abbrev sp8 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp9 := (TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp10 := (ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)
private noncomputable abbrev sp11 := (ℕ) × (TopologyByExample.CompleteErdosInfinity)
private noncomputable abbrev sp12 := (TopologyByExample.CompactCubes) ⊕ (Bool)
private noncomputable abbrev sp13 := (TopologyByExample.CompactCubes) ⊕ (ℕ)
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
private theorem condition4 : Nonempty (sp5) := by
  have h4 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h4
  have h10 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h10
  have h2 : Nonempty (sp5) := inferInstance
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
private theorem fact7 : ¬(PreconnectedSpace (sp1)) :=
  have _h11 : Nonempty (sp5) := condition4
  have _h15 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact8 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h18 : Nonempty (sp5) := condition4
  have _h19 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact9 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
private theorem fact10 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact11 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact12 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact13 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
private theorem fact14 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact15 : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact16 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
private theorem fact17 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact18 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact19 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic67 _ _ _ fact15 fact18 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact20 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic51 _ _ _ _ fact12 fact14 fact19 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact21 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h41 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h42 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact20 («conditional_rule.product-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact22 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact21 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact23 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact24 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact25 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
private theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic13 _ _ _ fact25 fact16 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact27 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact28 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic50 _ _ _ fact24 fact27 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact29 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact6 Shared01.fact319 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact30 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact31 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact34 Shared01.fact339 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic42 _ _ _ Shared02.fact45 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact33 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h66 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h67 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ _ _ fact28 fact30 fact31 fact32 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact34 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic61 _ _ _ fact33 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact35 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact36 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic23 _ _ _ fact14 fact11 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact37 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact55 Shared01.fact340 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact38 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic36 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact39 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic60 _ _ _ fact38 Shared00.fact447 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact40 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h81 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h82 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact28 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact41 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact40 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact42 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact43 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h89 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h90 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact42 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact44 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ fact43 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic50 _ _ _ fact24 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h97 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h98 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact45 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h103 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h104 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact26 («conditional_rule.product-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ fact48 («conditional_rule.sum-scattered» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact50 : ¬(DiscreteTopology (sp5)) :=
  have _h109 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic39 _ _ fact27 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact51 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ fact50 («conditional_rule.sum-discrete» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic63 _ _ _ Shared00.fact443 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact53 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact55 : ¬(CompactSpace (sp5)) :=
  have _h120 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h121 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact17 («conditional_rule.product-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact56 : ¬(CompactSpace (sp1)) :=
  propLogic61 _ _ _ fact55 («conditional_rule.sum-compact» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact57 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact58 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic50 _ _ _ fact57 fact16 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact59 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact60 : ¬(LocallyCompactSpace (sp5)) :=
  have _h132 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h133 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic38 _ _ _ fact59 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact61 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact62 : ¬(SigmaCompactSpace (sp5)) :=
  have _h138 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h139 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact16 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact63 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic61 _ _ _ fact62 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact64 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared00.fact441 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact65 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact66 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic33 _ _ _ _ fact24 fact12 fact65 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact67 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic42 _ _ _ fact66 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact68 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic62 _ _ _ fact67 Shared00.fact439 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact69 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h153 : Nonempty (sp5) := condition4
  have _h154 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6
  propLogic203 _ _ _ _ _ fact60 Shared00.fact440 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact70 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact71 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact72 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact19 Shared01.fact323 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact73 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic36 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact74 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic19 _ _ _ fact11 fact14 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact75 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic110 _ _ _ _ _ fact24 fact11 fact74 fact65 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
private theorem fact76 : TopologyByExample.NowhereLocallyCompactSpace (sp5) :=
  propLogic204 _ _ _ fact75 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact77 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic108 _ _ _ _ fact13 fact12 fact65 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact78 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact43 Shared01.fact333 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h176 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h177 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ fact24 fact25 fact77 fact78 fact72 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact80 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic205 _ _ _ _ _ _ _ _ _ _ fact73 Shared00.fact444 fact76 Shared00.fact440 fact79 («conditional_rule.sum-nlc-lc-symmetry» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact81 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact82 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
private theorem fact83 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h184 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h185 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic38 _ _ _ fact82 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic121 _ _ _ fact83 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact85 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact28 Shared01.fact324 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact86 : SecondCountableTopology (sp5) :=
  propLogic36 _ _ _ fact25 fact85 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact87 : SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic53 _ _ _ Shared03.fact57 Shared02.fact224 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact88 : SecondCountableTopology (sp1) :=
  propLogic60 _ _ _ fact86 fact87 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact89 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
private theorem fact90 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h199 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h200 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic38 _ _ _ fact89 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact91 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ fact90 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h203 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h188 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact88 fact91 h203
  exact h188
private theorem fact93 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h207 : Nonempty (ℕ → ℕ) := condition1
  have _h208 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic41 _ _ _ Shared01.fact332 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h210 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h211 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic41 _ _ _ fact93 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact95 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic61 _ _ _ fact94 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact96 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h217 : Nonempty (ℕ → ℕ) := condition1
  have _h218 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic41 _ _ _ Shared01.fact331 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h220 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h221 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic41 _ _ _ fact96 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact98 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact97 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact99 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h227 : Nonempty (ℕ → ℕ) := condition1
  have _h228 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic41 _ _ _ Shared01.fact326 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact100 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h230 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h231 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic41 _ _ _ fact99 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact101 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact100 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact102 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h237 : Nonempty (ℕ → ℕ) := condition1
  have _h238 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic41 _ _ _ Shared01.fact325 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact103 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h240 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h241 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic41 _ _ _ fact102 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact104 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact103 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact105 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic36 _ _ _ fact9 fact29 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic60 _ _ _ fact105 Shared00.fact434 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic60 _ _ _ fact73 Shared00.fact444 («conditional_rule.sum-separable» (X := (sp5)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact108 : ¬(PreconnectedSpace (sp4)) :=
  have _h251 : Nonempty (ℕ → Bool) := condition5
  have _h252 : Nonempty (sp5) := condition4
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact109 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h255 : Nonempty (ℕ → Bool) := condition5
  have _h256 : Nonempty (sp5) := condition4
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact110 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact111 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic3 _ _ fact108 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact112 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic157 _ _ _ fact33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact113 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact114 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact102 fact38 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact115 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic157 _ _ _ fact40 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact116 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic157 _ _ _ fact43 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic157 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact119 : ¬(DiscreteTopology (sp4)) :=
  propLogic155 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact120 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic36 _ _ _ Shared02.fact50 Shared01.fact337 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact121 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic36 _ _ _ fact74 fact120 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact122 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact88 fact121 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact123 : ¬(ContractibleSpace (sp4)) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact125 : ¬(CompactSpace (sp4)) :=
  propLogic157 _ _ _ fact55 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact126 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic157 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact127 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic157 _ _ _ fact62 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact128 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact129 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic206 _ _ _ Shared03.fact67 fact67 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact130 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h299 : Nonempty (ℕ → Bool) := condition5
  have _h300 : Nonempty (sp5) := condition4
  propLogic194 _ _ _ _ _ Shared03.fact100 fact40 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact131 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact132 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic207 _ _ _ _ _ _ _ _ _ _ Shared03.fact95 fact73 Shared03.fact81 fact76 fact79 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic160 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact135 : SecondCountableTopology (sp4) :=
  propLogic156 _ _ _ Shared03.fact57 fact86 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact136 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic157 _ _ _ fact90 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h315 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h310 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact135 fact136 h315
  exact h310
private theorem fact138 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic157 _ _ _ fact94 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact139 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic157 _ _ _ fact97 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact140 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic157 _ _ _ fact100 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact141 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic157 _ _ _ fact103 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact142 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact40 fact105 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact143 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact95 fact73 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact144 : ¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h330 : Nonempty (ℕ → ℕ) := condition1
  have _h331 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic42 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact145 : ¬(PreconnectedSpace (sp5)) :=
  have _h333 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h334 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic37 _ _ _ fact144 («conditional_rule.product-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact146 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic20 _ _ _ fact13 fact17 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact147 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic208 _ _ _ _ fact13 fact19 fact146 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (h3 := h3))
private theorem fact148 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h341 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h342 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic42 _ _ _ fact147 («conditional_rule.product-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact149 : ¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h347 : Nonempty TopologyByExample.RSWSpace := condition2
  propLogic39 _ _ Shared02.fact31 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact150 : ¬(Subsingleton ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact151 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic40 _ _ _ fact65 fact150 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact152 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact153 : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact154 : ¬(ContractibleSpace (sp5)) :=
  propLogic42 _ _ _ fact153 («conditional_rule.product-contractible» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact155 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic38 _ _ _ Shared02.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact156 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic41 _ _ _ fact155 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h362 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h363 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := condition3
  propLogic148 _ _ _ _ _ _ _ _ _ _ _ _ fact24 fact77 fact78 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h370 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h369 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact86 fact90 h370
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty ℕ := by
  have h374 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h374
  have h373 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h374
    exact (inferInstance))
  exact h373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h375 : Nonempty ℕ := condition161
  let : Nonempty ℕ := h375
  have h372 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h372
private theorem fact163 : ¬(PreconnectedSpace (sp2)) :=
  have _h376 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  have _h377 : Nonempty (sp5) := condition4
  propLogic54 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h380 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  have _h381 : Nonempty (sp5) := condition4
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact165 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic63 _ _ _ fact21 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact166 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact167 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic63 _ _ _ fact33 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact168 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact169 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic60 _ _ _ Shared02.fact363 fact38 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact170 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic63 _ _ _ fact40 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic63 _ _ _ fact43 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic63 _ _ _ fact48 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact174 : ¬(DiscreteTopology (sp2)) :=
  propLogic63 _ _ _ fact50 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact175 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic60 _ _ _ Shared02.fact353 fact121 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact176 : ¬(ContractibleSpace (sp2)) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact177 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact178 : ¬(CompactSpace (sp2)) :=
  propLogic63 _ _ _ fact55 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact179 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact180 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact62 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic61 _ _ _ Shared02.fact351 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact182 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic173 _ _ _ Shared02.fact329 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h420 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  have _h421 : Nonempty (sp5) := condition4
  propLogic209 _ _ _ _ _ Shared02.fact360 fact40 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact184 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic210 _ _ _ _ _ _ _ Shared02.fact333 fact86 Shared02.fact354 Shared02.fact319 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact186 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact187 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic123 _ _ _ fact83 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact188 : SecondCountableTopology (sp2) :=
  propLogic60 _ _ _ Shared02.fact333 fact86 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact189 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic63 _ _ _ fact90 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h436 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h431 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact188 fact189 h436
  exact h431
private theorem fact191 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic63 _ _ _ fact94 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact192 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ fact97 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact193 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ fact100 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact194 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ fact103 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact195 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic60 _ _ _ Shared02.fact310 fact105 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
private theorem fact196 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic60 _ _ _ Shared02.fact356 fact73 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition197 : Nonempty TopologyByExample.MetricFan := by
  have h450 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty TopologyByExample.CompactCubes := by
  have h452 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h452
private theorem fact199 : ¬(PreconnectedSpace (sp7)) :=
  have _h451 : Nonempty TopologyByExample.MetricFan := condition197
  have _h453 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact5 («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact200 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h456 : Nonempty TopologyByExample.MetricFan := condition197
  have _h457 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact6 («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact201 : ¬(LocallyConnectedSpace (sp7)) :=
  have _h460 : Nonempty TopologyByExample.MetricFan := condition197
  have _h461 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact12 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact202 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h465 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic2 _ _ Shared00.fact17 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
private theorem fact203 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic40 _ _ _ Shared01.fact155 fact202 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact204 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h471 : Nonempty TopologyByExample.MetricFan := condition197
  have _h472 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact30 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact206 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h475 : Nonempty TopologyByExample.MetricFan := condition197
  have _h476 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact31 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact207 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h479 : Nonempty TopologyByExample.MetricFan := condition197
  have _h480 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact35 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact208 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h483 : Nonempty TopologyByExample.MetricFan := condition197
  have _h484 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact37 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact209 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h487 : Nonempty TopologyByExample.MetricFan := condition197
  have _h488 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic37 _ _ _ Shared00.fact32 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact210 : ¬(DiscreteTopology (sp7)) :=
  have _h491 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic39 _ _ Shared01.fact136 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact211 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h494 : Nonempty TopologyByExample.MetricFan := condition197
  have _h495 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic41 _ _ _ Shared00.fact26 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact212 : SigmaCompactSpace (sp7) :=
  propLogic36 _ _ _ Shared03.fact297 Shared00.fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact213 : RegularSpace (sp7) :=
  propLogic36 _ _ _ Shared01.fact151 Shared00.fact21 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact214 : T1Space (sp7) :=
  propLogic36 _ _ _ Shared03.fact329 Shared00.fact29 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact215 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h505 : Nonempty TopologyByExample.MetricFan := condition197
  have _h506 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic41 _ _ _ Shared00.fact11 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact216 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic113 _ _ _ _ _ fact212 fact213 fact214 fact215 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact217 : ¬(ContractibleSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact7 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact218 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic41 _ _ _ Shared00.fact15 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact219 : ¬(CompactSpace (sp7)) :=
  have _h514 : Nonempty TopologyByExample.MetricFan := condition197
  have _h515 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic42 _ _ _ Shared03.fact288 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact220 : ¬(LocallyCompactSpace (sp7)) :=
  have _h518 : Nonempty TopologyByExample.MetricFan := condition197
  have _h519 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic38 _ _ _ Shared03.fact304 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact221 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic43 _ _ _ Shared03.fact323 Shared00.fact25 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact222 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic37 _ _ _ Shared00.fact17 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact223 : ¬(WeaklyLocallyCompactSpace (sp7)) :=
  have _h527 : Nonempty TopologyByExample.MetricFan := condition197
  have _h528 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic42 _ _ _ Shared03.fact287 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic124 _ _ _ fact223 fact221 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp7)) (h2 := h2))
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact226 : SecondCountableTopology (sp7) :=
  propLogic36 _ _ _ Shared03.fact300 Shared00.fact18 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact227 : T2Space (sp7) :=
  propLogic36 _ _ _ Shared03.fact302 Shared00.fact28 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact228 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic118 _ _ _ _ _ fact212 fact226 fact227 fact220 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp7)))
private theorem fact229 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic3 _ _ fact225 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact230 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h542 : Nonempty TopologyByExample.MetricFan := condition197
  have _h543 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic41 _ _ _ Shared00.fact27 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact231 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h546 : Nonempty TopologyByExample.MetricFan := condition197
  have _h547 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic200 _ _ _ _ _ Shared00.fact0 Shared00.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact232 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h550 : Nonempty TopologyByExample.MetricFan := condition197
  have _h551 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic41 _ _ _ Shared00.fact14 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact233 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  have _h554 : Nonempty TopologyByExample.MetricFan := condition197
  have _h555 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic41 _ _ _ Shared00.fact10 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact234 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic36 _ _ _ Shared03.fact307 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact235 : TopologicalSpace.MetrizableSpace (sp7) :=
  propLogic36 _ _ _ Shared03.fact293 Shared00.fact2 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact236 : PerfectlyNormalSpace (sp7) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp7)))
private theorem fact237 : CompletelyNormalSpace (sp7) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp7)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic8 _ _ _ _ fact226 fact237 fact234 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic36 _ _ _ Shared03.fact294 Shared00.fact1 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact240 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic36 _ _ _ Shared03.fact327 Shared00.fact33 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact241 : ¬(PreconnectedSpace (sp8)) :=
  have _h572 : Nonempty TopologyByExample.MetricFan := condition197
  have _h573 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact242 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h576 : Nonempty TopologyByExample.MetricFan := condition197
  have _h577 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact243 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic37 _ _ _ Shared00.fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact246 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact30 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact248 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact31 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact249 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact32 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact252 : ¬(DiscreteTopology (sp8)) :=
  propLogic37 _ _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact253 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact26 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact254 : ¬(ContractibleSpace (sp8)) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact255 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact256 : ¬(CompactSpace (sp8)) :=
  propLogic42 _ _ _ Shared03.fact288 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact257 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic42 _ _ _ Shared03.fact304 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact258 : SigmaCompactSpace (sp8) :=
  propLogic53 _ _ _ Shared03.fact297 Shared00.fact34 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact259 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact25 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact260 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic204 _ _ _ Shared01.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact261 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h616 : Nonempty TopologyByExample.MetricFan := condition197
  have _h617 : Nonempty TopologyByExample.CompactCubes := condition198
  propLogic194 _ _ _ _ _ Shared03.fact330 Shared00.fact31 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact262 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact263 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic211 _ _ _ _ _ _ _ Shared03.fact300 Shared00.fact18 Shared03.fact292 Shared01.fact136 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact265 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic41 _ _ _ Shared00.fact27 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact266 : SecondCountableTopology (sp8) :=
  propLogic53 _ _ _ Shared03.fact300 Shared00.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact267 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic37 _ _ _ Shared00.fact14 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h632 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h627 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact266 fact267 h632
  exact h627
private theorem fact269 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact11 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact270 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic37 _ _ _ Shared00.fact10 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact271 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic53 _ _ _ Shared03.fact307 Shared00.fact9 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact272 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic53 _ _ _ Shared01.fact158 Shared00.fact36 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact273 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic53 _ _ _ Shared03.fact294 Shared00.fact1 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact274 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic53 _ _ _ Shared03.fact327 Shared00.fact33 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact275 : ¬(PreconnectedSpace (sp13)) :=
  have _h646 : Nonempty TopologyByExample.CompactCubes := condition198
  have _h647 : Nonempty ℕ := condition161
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact276 : ¬(TopologyByExample.PathPreconnectedSpace (sp13)) :=
  have _h650 : Nonempty TopologyByExample.CompactCubes := condition198
  have _h651 : Nonempty ℕ := condition161
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact277 : ¬(LocallyConnectedSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.BiconnectedSpace (sp13)) :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp13)))
private theorem fact279 : ¬(TopologyByExample.HasCountableDispersionSet (sp13)) :=
  propLogic61 _ _ _ Shared00.fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact280 : ¬(TopologyByExample.HasDispersionPoint (sp13)) :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp13)))
private theorem fact281 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact30 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact282 : ¬(TotallyDisconnectedSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact31 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact283 : ¬(TotallySeparatedSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact284 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact285 : ¬(TopologyByExample.ScatteredSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact32 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact286 : ¬(DiscreteTopology (sp13)) :=
  propLogic61 _ _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.PunctiformSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact288 : ¬(ContractibleSpace (sp13)) :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp13)))
private theorem fact289 : ¬(TopologyByExample.FixedPointProperty (sp13)) :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp13)))
private theorem fact290 : ¬(CompactSpace (sp13)) :=
  propLogic63 _ _ _ Shared03.fact238 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact291 : LocallyCompactSpace (sp13) :=
  propLogic60 _ _ _ Shared00.fact23 Shared03.fact271 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact292 : SigmaCompactSpace (sp13) :=
  propLogic60 _ _ _ Shared00.fact34 Shared03.fact281 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact293 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact25 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact294 : TopologyByExample.HasIsolatedPoint (sp13) :=
  propLogic105 _ _ _ Shared02.fact328 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact295 : ¬(TopologyByExample.HomogeneousSpace (sp13)) :=
  have _h690 : Nonempty TopologyByExample.CompactCubes := condition198
  have _h691 : Nonempty ℕ := condition161
  propLogic152 _ _ _ Shared00.fact12 Shared03.fact270 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact296 : ¬(TopologyByExample.BihomogeneousSpace (sp13)) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp13)))
private theorem fact297 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp13)) :=
  propLogic195 _ _ _ _ _ _ _ _ _ _ Shared00.fact33 Shared03.fact279 Shared00.fact17 Shared03.fact236 Shared00.fact8 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact298 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp13)) :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp13)))
private theorem fact299 : ¬(TopologyByExample.RigidSpace (sp13)) :=
  propLogic121 _ _ _ Shared00.fact27 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact300 : SecondCountableTopology (sp13) :=
  propLogic60 _ _ _ Shared00.fact18 Shared03.fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.EmbeddableInRealLine (sp13)) :=
  propLogic61 _ _ _ Shared00.fact14 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) := by
  have h706 : (SecondCountableTopology (sp13)) → (∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp13)) := by
    clear * -
    let X : Type _ := sp13
    intro h1 h2
    let : SecondCountableTopology (sp13) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp13))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp13))
  have h701 : ¬(∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp13)) (∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) (SecondCountableTopology (sp13)) fact300 fact301 h706
  exact h701
private theorem fact303 : ¬(TopologyByExample.DimAtMostOneSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact11 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact304 : ¬(TopologyByExample.FiniteDimensionalSpace (sp13)) :=
  propLogic61 _ _ _ Shared00.fact10 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact305 : TopologyByExample.CountableDimensionalSpace (sp13) :=
  propLogic60 _ _ _ Shared00.fact9 Shared03.fact246 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact306 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp13) :=
  propLogic60 _ _ _ Shared00.fact36 Shared02.fact369 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact307 : TopologicalSpace.IsCompletelyMetrizableSpace (sp13) :=
  propLogic60 _ _ _ Shared00.fact1 Shared03.fact241 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact308 : TopologicalSpace.SeparableSpace (sp13) :=
  propLogic60 _ _ _ Shared00.fact33 Shared03.fact279 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition309 : Nonempty Bool := by
  have h722 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h722
  have h721 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h722
    exact (inferInstance))
  exact h721
private theorem fact310 : ¬(PreconnectedSpace (sp12)) :=
  have _h720 : Nonempty TopologyByExample.CompactCubes := condition198
  have _h723 : Nonempty Bool := condition309
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h726 : Nonempty TopologyByExample.CompactCubes := condition198
  have _h727 : Nonempty Bool := condition309
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact312 : ¬(LocallyConnectedSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact313 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact314 : ¬(TopologyByExample.HasCountableDispersionSet (sp12)) :=
  propLogic42 _ _ _ Shared00.fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact315 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp12)))
private theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact30 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact317 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact31 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact318 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact319 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact32 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact321 : ¬(DiscreteTopology (sp12)) :=
  propLogic42 _ _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact322 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact26 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact323 : ¬(ContractibleSpace (sp12)) :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact324 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact325 : CompactSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact0 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact326 : LocallyCompactSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact23 Shared03.fact80 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact327 : SigmaCompactSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact34 Shared02.fact129 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact25 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact329 : TopologyByExample.HasIsolatedPoint (sp12) :=
  propLogic56 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact330 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h766 : Nonempty TopologyByExample.CompactCubes := condition198
  have _h767 : Nonempty Bool := condition309
  propLogic140 _ _ _ Shared00.fact12 Shared02.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact331 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic3 _ _ fact330 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact332 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp12)) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ Shared00.fact33 Shared03.fact94 Shared00.fact17 Shared03.fact38 Shared00.fact8 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact334 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic38 _ _ _ Shared00.fact27 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact335 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ Shared00.fact0 Shared03.fact43 Shared00.fact20 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact336 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic42 _ _ _ Shared00.fact14 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact11 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.FiniteDimensionalSpace (sp12)) :=
  propLogic42 _ _ _ Shared00.fact10 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact339 : TopologyByExample.CountableDimensionalSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact9 Shared02.fact105 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact340 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact36 Shared02.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact341 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact1 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact342 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic53 _ _ _ Shared00.fact33 Shared03.fact94 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact343 : ¬(PreconnectedSpace (sp10)) :=
  have _h794 : Nonempty (ℕ → Bool) := condition5
  have _h795 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact344 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h798 : Nonempty (ℕ → Bool) := condition5
  have _h799 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact345 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact346 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact347 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact348 : TopologyByExample.TotallyPathDisconnectedSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact102 fact36 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact349 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic37 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact350 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic37 _ _ _ fact42 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic37 _ _ _ fact45 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact352 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact353 : ¬(DiscreteTopology (sp10)) :=
  propLogic42 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact354 : TopologyByExample.PunctiformSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact88 fact74 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact355 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact356 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic53 _ _ _ Shared03.fact76 fact355 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact357 : ¬(ContractibleSpace (sp10)) :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact358 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact359 : ¬(CompactSpace (sp10)) :=
  propLogic37 _ _ _ fact17 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact360 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic37 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact361 : ¬(SigmaCompactSpace (sp10)) :=
  propLogic37 _ _ _ fact16 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact362 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic42 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact363 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic43 _ _ _ Shared03.fact67 fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact364 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h840 : Nonempty (ℕ → Bool) := condition5
  have _h841 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic194 _ _ _ _ _ Shared03.fact100 fact28 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact365 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic3 _ _ fact364 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact366 : BaireSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact367 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic125 _ _ _ _ _ fact24 fact25 fact366 fact77 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact368 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic212 _ _ _ _ _ _ _ _ _ _ Shared03.fact95 fact71 Shared03.fact81 fact75 fact367 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact369 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact370 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact371 : SecondCountableTopology (sp10) :=
  propLogic53 _ _ _ Shared03.fact57 fact25 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact372 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic37 _ _ _ fact89 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h860 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h855 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact371 fact372 h860
  exact h855
private theorem fact374 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
private theorem fact375 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact72 fact374 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact376 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact377 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact73 fact376 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact378 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic32 _ _ _ _ fact376 fact25 fact15 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact379 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact71 fact378 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact380 : ParacompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact381 : NormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic5 _ _ _ fact380 fact11 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact382 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic24 _ _ _ fact381 fact376 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact383 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact106 fact382 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact40 fact9 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact385 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic53 _ _ _ Shared03.fact95 fact71 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact386 : ¬(PreconnectedSpace (sp11)) :=
  have _h884 : Nonempty ℕ := condition161
  have _h885 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic42 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h888 : Nonempty ℕ := condition161
  have _h889 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact147 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact388 : ¬(LocallyConnectedSpace (sp11)) :=
  have _h892 : Nonempty ℕ := condition161
  have _h893 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact20 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact389 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact11 fact65 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact390 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp11)))
private theorem fact391 : TopologyByExample.TotallyPathDisconnectedSpace (sp11) :=
  propLogic36 _ _ _ Shared03.fact284 fact36 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact392 : ¬(TotallyDisconnectedSpace (sp11)) :=
  have _h902 : Nonempty ℕ := condition161
  have _h903 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact28 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact393 : ¬(TotallySeparatedSpace (sp11)) :=
  have _h906 : Nonempty ℕ := condition161
  have _h907 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact42 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h910 : Nonempty ℕ := condition161
  have _h911 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact45 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact395 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  have _h914 : Nonempty ℕ := condition161
  have _h915 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact26 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact396 : ¬(DiscreteTopology (sp11)) :=
  have _h918 : Nonempty ℕ := condition161
  propLogic39 _ _ fact27 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact397 : TopologyByExample.PunctiformSpace (sp11) :=
  propLogic36 _ _ _ Shared02.fact49 fact74 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact398 : TopologyByExample.HasCountableDispersionSet (sp11) :=
  have _h923 : Nonempty ℕ := condition161
  have _h924 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact245 Shared03.fact266 fact355 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact399 : ¬(ContractibleSpace (sp11)) :=
  propLogic37 _ _ _ fact153 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic38 _ _ _ Shared02.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact401 : ¬(CompactSpace (sp11)) :=
  have _h931 : Nonempty ℕ := condition161
  have _h932 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact17 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact402 : ¬(LocallyCompactSpace (sp11)) :=
  have _h935 : Nonempty ℕ := condition161
  have _h936 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic41 _ _ _ fact59 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact403 : ¬(SigmaCompactSpace (sp11)) :=
  have _h939 : Nonempty ℕ := condition161
  have _h940 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic37 _ _ _ fact16 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact404 : TopologyByExample.NowhereLocallyCompactSpace (sp11) :=
  propLogic56 _ _ _ fact75 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact405 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic37 _ _ _ fact66 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact406 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h947 : Nonempty ℕ := condition161
  have _h948 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact266 fact24 fact77 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact407 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact408 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  have _h953 : Nonempty ℕ := condition161
  have _h954 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact266 Shared03.fact279 fact24 fact25 fact77 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  have _h959 : Nonempty ℕ := condition161
  have _h960 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic41 _ _ _ fact82 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact411 : SecondCountableTopology (sp11) :=
  propLogic36 _ _ _ Shared03.fact255 fact25 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact412 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  have _h966 : Nonempty ℕ := condition161
  have _h967 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  propLogic41 _ _ _ fact89 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h969 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h962 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact411 fact412 h969
  exact h962
private theorem fact414 : TopologyByExample.DimAtMostOneSpace (sp11) :=
  propLogic214 _ _ _ _ _ _ _ _ Shared03.fact236 fact374 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact415 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic215 _ _ _ _ _ _ _ _ Shared03.fact236 fact376 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact416 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic36 _ _ _ Shared03.fact246 fact378 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact417 : NormalSpace (sp11) :=
  have _h978 : Nonempty ℕ := condition161
  propLogic216 _ _ _ Shared03.fact236 fact381 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact418 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic24 _ _ _ fact417 fact415 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp11)))
private theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic36 _ _ _ Shared03.fact241 fact9 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact420 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic36 _ _ _ Shared03.fact279 fact71 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact421 : ¬(PreconnectedSpace (sp6)) :=
  have _h986 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h987 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact422 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h990 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h991 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact423 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic155 _ _ _ fact20 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact424 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact425 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ fact424 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact426 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic156 _ _ _ fact36 Shared02.fact363 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact427 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic155 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact428 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic155 _ _ _ fact42 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic155 _ _ _ fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact430 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic155 _ _ _ fact26 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact431 : ¬(DiscreteTopology (sp6)) :=
  propLogic155 _ _ _ fact27 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact432 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic156 _ _ _ fact74 Shared02.fact353 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact433 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic156 _ _ _ fact355 Shared02.fact326 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact434 : ¬(ContractibleSpace (sp6)) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact435 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact436 : ¬(CompactSpace (sp6)) :=
  propLogic155 _ _ _ fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact437 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic155 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact438 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic155 _ _ _ fact16 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact439 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic157 _ _ _ Shared02.fact351 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact440 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic158 _ _ _ Shared02.fact329 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact441 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1030 : Nonempty TopologyByExample.CompleteErdosInfinity := condition0
  have _h1031 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  propLogic175 _ _ _ _ _ fact28 Shared02.fact360 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact442 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact441 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact443 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic151 _ _ _ _ _ _ _ fact25 Shared02.fact333 Shared02.fact354 Shared02.fact319 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact444 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact445 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic160 _ _ _ fact82 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact446 : SecondCountableTopology (sp6) :=
  propLogic156 _ _ _ fact25 Shared02.fact333 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact447 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic155 _ _ _ fact89 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h1046 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h1041 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact446 fact447 h1046
  exact h1041
private theorem fact449 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic156 _ _ _ fact374 Shared02.fact317 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact450 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic156 _ _ _ fact376 Shared02.fact323 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact451 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic156 _ _ _ fact378 Shared02.fact313 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact452 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic156 _ _ _ fact382 Shared02.fact371 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact453 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic156 _ _ _ fact9 Shared02.fact310 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact454 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic156 _ _ _ fact71 Shared02.fact356 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition455 : Nonempty TopologyByExample.CompleteErdos := by
  have h1060 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h1060
private theorem fact456 : ¬(PreconnectedSpace (sp9)) :=
  have _h1061 : Nonempty TopologyByExample.CompleteErdos := condition455
  have _h1062 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact457 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h1065 : Nonempty TopologyByExample.CompleteErdos := condition455
  have _h1066 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition162
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact458 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact459 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact460 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
private theorem fact461 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact460 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact462 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic66 _ _ _ fact459 fact461 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
private theorem fact463 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic155 _ _ _ fact462 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact464 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact465 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact466 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact467 : TopologyByExample.TotallyPathDisconnectedSpace (sp9) :=
  propLogic156 _ _ _ fact466 Shared02.fact363 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact468 : TotallyDisconnectedSpace (sp9) :=
  propLogic156 _ _ _ fact459 Shared02.fact360 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact469 : TotallySeparatedSpace (sp9) :=
  propLogic156 _ _ _ fact458 Shared02.fact366 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic155 _ _ _ fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact471 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact472 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact473 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic85 _ _ _ fact472 fact460 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact474 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic155 _ _ _ fact473 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact475 : ¬(DiscreteTopology (sp9)) :=
  propLogic155 _ _ _ fact461 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact476 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.CompleteErdos)))
private theorem fact477 : TopologyByExample.PunctiformSpace (sp9) :=
  propLogic156 _ _ _ fact476 Shared02.fact353 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact478 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)))
private theorem fact479 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic156 _ _ _ fact478 Shared02.fact326 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact480 : ¬(ContractibleSpace (sp9)) :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact481 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact482 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
private theorem fact483 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact484 : ¬(CompactSpace (sp9)) :=
  propLogic155 _ _ _ fact483 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact485 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
private theorem fact486 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  have _h1117 : Nonempty TopologyByExample.CompleteErdos := condition455
  propLogic64 _ _ fact485 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact487 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact486 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact488 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic155 _ _ _ fact487 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact489 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic155 _ _ _ fact482 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact490 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic157 _ _ _ Shared02.fact351 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact491 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic158 _ _ _ Shared02.fact329 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact492 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ _ _ _ _ fact461 Shared02.fact329 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact493 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact494 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem fact495 : SecondCountableTopology TopologyByExample.CompleteErdos :=
  propLogic12 _ _ _ fact472 fact494 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact496 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic151 _ _ _ _ _ _ _ fact495 Shared02.fact333 Shared02.fact354 Shared02.fact319 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact497 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact498 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_rigid
private theorem fact499 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic160 _ _ _ fact498 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact500 : SecondCountableTopology (sp9) :=
  propLogic156 _ _ _ fact495 Shared02.fact333 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact501 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
private theorem fact502 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic155 _ _ _ fact501 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h1144 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h1139 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact500 fact502 h1144
  exact h1139
private theorem fact504 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
private theorem fact505 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic156 _ _ _ fact504 Shared02.fact317 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact506 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact507 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic156 _ _ _ fact506 Shared02.fact323 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact508 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
private theorem fact509 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic32 _ _ _ _ fact506 fact495 fact508 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact510 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic156 _ _ _ fact509 Shared02.fact313 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact511 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact512 : T2Space TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
private theorem fact513 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ _ fact511 fact512 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem fact514 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic24 _ _ _ fact513 fact506 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem fact515 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic156 _ _ _ fact514 Shared02.fact371 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact516 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic156 _ _ _ fact471 Shared02.fact310 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact517 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic156 _ _ _ fact494 Shared02.fact356 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition518 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h1172 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition519 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h1174 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h1174
private theorem fact520 : ¬(PreconnectedSpace (sp3)) :=
  have _h1173 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition518
  have _h1175 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition519
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact521 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h1178 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition518
  have _h1179 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition519
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact522 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact523 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic3 _ _ fact520 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact524 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic63 _ _ _ Shared00.fact58 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact525 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact526 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact15 Shared00.fact69 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact527 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact528 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact530 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact531 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ _ Shared03.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact532 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact533 : ¬(ContractibleSpace (sp3)) :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact534 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic2 _ _ fact520 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact535 : CompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact0 Shared00.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact536 : LocallyCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact11 Shared00.fact63 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact537 : SigmaCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact14 Shared00.fact67 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact538 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact539 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic62 _ _ _ Shared03.fact24 Shared00.fact60 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact540 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact33 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact541 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp3)))
private theorem fact542 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact543 : SecondCountableTopology (sp3) :=
  propLogic60 _ _ _ Shared03.fact9 Shared00.fact48 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact544 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic104 _ _ _ fact543 fact540 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact545 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact542 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact546 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic123 _ _ _ Shared00.fact64 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact547 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact0 Shared00.fact39 Shared03.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact548 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic61 _ _ _ Shared03.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact549 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic63 _ _ _ Shared00.fact55 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact550 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic63 _ _ _ Shared00.fact54 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact551 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic63 _ _ _ Shared00.fact50 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact552 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic63 _ _ _ Shared00.fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact553 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact7 Shared00.fact43 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact554 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact10 Shared00.fact66 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition555 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h1250 : Nonempty (ℕ → Bool) := condition5
  let : Nonempty (ℕ → Bool) := h1250
  have h1251 : Nonempty ℕ := condition161
  let : Nonempty ℕ := h1251
  have h1249 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h1249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h1252 : Nonempty ((ℕ → Bool) × (ℕ)) := condition555
  let : Nonempty ((ℕ → Bool) × (ℕ)) := h1252
  have h1248 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h1248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition557 : Nonempty (sp3) := by
  have h1255 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition518
  let : Nonempty TopologyByExample.SineInsertionConstruction.Space := h1255
  have h1254 : Nonempty (sp3) := inferInstance
  exact h1254
private theorem fact558 : ¬(PreconnectedSpace (sp0)) :=
  have _h1253 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition556
  have _h1256 : Nonempty (sp3) := condition557
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact559 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1259 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition556
  have _h1260 : Nonempty (sp3) := condition557
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact560 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic63 _ _ _ fact522 («conditional_rule.sum-locally-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact561 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact562 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic63 _ _ _ fact524 («conditional_rule.sum-has-countable-dispersion-set» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact563 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic2 _ _ fact562 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact564 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact443 fact526 («conditional_rule.sum-totally-path-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact565 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic63 _ _ _ fact527 («conditional_rule.sum-totally-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact566 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic63 _ _ _ fact528 («conditional_rule.sum-totally-separated» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact567 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic63 _ _ _ fact529 («conditional_rule.sum-zero-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact568 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic63 _ _ _ fact530 («conditional_rule.sum-scattered» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact569 : ¬(DiscreteTopology (sp0)) :=
  propLogic63 _ _ _ fact531 («conditional_rule.sum-discrete» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact570 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic63 _ _ _ fact532 («conditional_rule.sum-punctiform» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact571 : ¬(ContractibleSpace (sp0)) :=
  propLogic3 _ _ fact559 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact572 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact558 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact573 : ¬(CompactSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact396 («conditional_rule.sum-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact574 : LocallyCompactSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact421 fact536 («conditional_rule.sum-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact575 : SigmaCompactSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact435 fact537 («conditional_rule.sum-sigma-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact576 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic63 _ _ _ fact538 («conditional_rule.sum-nowhere-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact577 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic62 _ _ _ Shared01.fact416 fact539 («conditional_rule.sum-has-isolated-point-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact578 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic63 _ _ _ fact540 («conditional_rule.sum-open-orbits» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact579 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp0)))
private theorem fact580 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact579 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact581 : SecondCountableTopology (sp0) :=
  propLogic60 _ _ _ Shared01.fact426 fact543 («conditional_rule.sum-second-countable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact582 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic104 _ _ _ fact581 fact578 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact583 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact580 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact584 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic123 _ _ _ fact546 («conditional_rule.sum-not-rigid-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact585 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic63 _ _ _ fact548 («conditional_rule.sum-embeddable-in-real-line» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1315 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1312 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact581 fact585 h1315
  exact h1312
private theorem fact587 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic63 _ _ _ fact549 («conditional_rule.sum-dim-at-most-one» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact588 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic63 _ _ _ fact550 («conditional_rule.sum-finite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact589 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic63 _ _ _ fact551 («conditional_rule.sum-countable-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact590 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic63 _ _ _ fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact591 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact404 fact553 («conditional_rule.sum-completely-metrizable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
private theorem fact592 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact430 fact554 («conditional_rule.sum-separable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := (sp3)))
-- 0000010000000000000000000000000: sum(product(complete-erdos-dispersion-space, product(baire-space, rsw-space)), sum(cantor-set, pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact7, fact8, fact22, fact23, fact35, fact39, fact41, fact44, fact47, fact49, fact51, fact52, fact34, fact53, fact54, fact56, fact61, fact63, fact64, fact68, fact69, fact70, fact80, fact81, fact84, fact92, fact91, fact95, fact98, fact101, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (32 : Nat).testBit i.val) :=
  Core.mk_realises 32 (dec_false fact7) (dec_false fact8) (dec_false fact22) (dec_false fact23) (dec_false fact35) (dec_true fact39) (dec_false fact41) (dec_false fact44) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact34) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact80) (dec_false fact81) (dec_false fact84) (dec_false fact92) (dec_false fact91) (dec_false fact95) (dec_false fact98) (dec_false fact101) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact106, fact107⟩, realises5⟩
-- 0000010000010000000000000000000: sum(cantor-set, product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact108, fact109, fact110, fact111, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact122, fact112, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact137, fact136, fact138, fact139, fact140, fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (2080 : Nat).testBit i.val) :=
  Core.mk_realises 2080 (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact122) (dec_false fact112) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact137) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact142, fact143⟩, realises6⟩
-- 0000010000010000001000000000000: product(complete-erdos-dispersion-space, product(baire-space, rsw-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) := ⟨fact145, fact148, fact21, fact151, fact152, fact38, fact40, fact43, fact46, fact48, fact50, fact121, fact33, fact154, fact156, fact55, fact60, fact62, fact76, fact67, fact157, fact158, fact79, fact159, fact83, fact160, fact90, fact94, fact97, fact100, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) = (fun i ↦ (264224 : Nat).testBit i.val) :=
  Core.mk_realises 264224 (dec_false fact145) (dec_false fact148) (dec_false fact21) (dec_false fact151) (dec_false fact152) (dec_true fact38) (dec_false fact40) (dec_false fact43) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_true fact121) (dec_false fact33) (dec_false fact154) (dec_false fact156) (dec_false fact55) (dec_false fact60) (dec_false fact62) (dec_true fact76) (dec_false fact67) (dec_false fact157) (dec_false fact158) (dec_false fact79) (dec_false fact159) (dec_false fact83) (dec_false fact160) (dec_false fact90) (dec_false fact94) (dec_false fact97) (dec_false fact100) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), inferInstance, ⟨fact105, fact73⟩, realises22⟩
-- 0000010000010000000100000000000: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact163, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact167, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact190, fact189, fact191, fact192, fact193, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (526368 : Nat).testBit i.val) :=
  Core.mk_realises 526368 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact167) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact190) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526368 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨fact195, fact196⟩, realises26⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨fact199, fact200, fact201, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact216, fact217, fact218, fact219, fact220, fact212, fact221, fact222, fact224, fact225, fact228, fact229, fact230, fact231, fact232, fact215, fact233, fact234, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact212) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact215) (dec_false fact233) (dec_true fact234) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨fact239, fact240⟩, realises59⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact241, fact242, fact243, fact244, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact245, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact268, fact267, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact245) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact268) (dec_false fact267) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact273, fact274⟩, realises65⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨fact275, fact276, fact277, fact278, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact279, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact302, fact301, fact303, fact304, fact305, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact279) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact302) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨fact307, fact308⟩, realises67⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact310, fact311, fact312, fact313, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact314, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact314) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact341, fact342⟩, realises69⟩
-- 0000010000011000000000000001111: sum(cantor-set, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) := ⟨fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact368, fact369, fact370, fact373, fact372, fact375, fact377, fact379, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  Core.mk_realises 2013272096 (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact373) (dec_false fact372) (dec_true fact375) (dec_true fact377) (dec_true fact379) (dec_true fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact384, fact385⟩, realises105⟩
-- 0000010000011000001000000001111: product(discrete-naturals, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact413, fact412, fact414, fact415, fact416, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  Core.mk_realises 2013534240 (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact413) (dec_false fact412) (dec_true fact414) (dec_true fact415) (dec_true fact416) (dec_true fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact419, fact420⟩, realises125⟩
-- 0000010000011000000100000001111: sum(complete-erdos-dispersion-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact448, fact447, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  Core.mk_realises 2013796384 (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact448) (dec_false fact447) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact453, fact454⟩, realises129⟩
-- 0000011100011000000100000001111: sum(complete-erdos-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact456, fact457, fact463, fact464, fact465, fact467, fact468, fact469, fact470, fact474, fact475, fact477, fact479, fact480, fact481, fact484, fact488, fact489, fact490, fact491, fact492, fact493, fact496, fact497, fact499, fact503, fact502, fact505, fact507, fact510, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  Core.mk_realises 2013796576 (dec_false fact456) (dec_false fact457) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact467) (dec_true fact468) (dec_true fact469) (dec_false fact470) (dec_false fact474) (dec_false fact475) (dec_true fact477) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact484) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact496) (dec_false fact497) (dec_false fact499) (dec_false fact503) (dec_false fact502) (dec_true fact505) (dec_true fact507) (dec_true fact510) (dec_true fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact516, fact517⟩, realises130⟩
-- 0000010000000001110000000000000: sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact520, fact521, fact522, fact523, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact524, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact541, fact542, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (229408 : Nat).testBit i.val) :=
  Core.mk_realises 229408 (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact524) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_true fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact541) (dec_false fact542) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact553, fact554⟩, realises197⟩
-- 0000010000000000110000000000000: sum(sum(product(cantor-set, discrete-naturals), pseudo-arc), sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (¬(PreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (LocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact558, fact559, fact560, fact561, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact562, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact579, fact580, fact582, fact583, fact584, fact586, fact585, fact587, fact588, fact589, fact590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (196640 : Nat).testBit i.val) :=
  Core.mk_realises 196640 (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact562) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact579) (dec_false fact580) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact586) (dec_false fact585) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196640 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact591, fact592⟩, realises209⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
