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
public import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
import TopologyByExample.Spaces.HighDimDispersionPartition
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWPunctures
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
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
import TopologyByExample.Theorems.EarringArcs
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := (ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev sp3 := (Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev sp5 := (Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev sp6 := (ℕ) × (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev sp7 := (Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp8 := (OnePoint (ℕ)) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp10 := (Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp11 := (ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
private noncomputable abbrev sp12 := (ℕ) ⊕ (ℕ → unitInterval)
private theorem fact0 : T1Space (ℕ → unitInterval) :=
  propLogic3 _ _ Shared03.fact458 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact1 : T1Space (sp8) :=
  propLogic79 _ _ _ Shared01.fact467 fact0 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact2 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic189 _ _ _ Shared00.fact247 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact3 : ¬(DiscreteTopology (sp8)) :=
  propLogic83 _ _ _ Shared01.fact155 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact4 : ¬(Subsingleton (sp8)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp8)))
private theorem fact5 : ¬(PreconnectedSpace (sp8)) :=
  propLogic252 _ _ _ _ fact1 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp8)))
private theorem fact6 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact7 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic81 _ _ _ Shared01.fact478 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact9 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic0 _ _ _ fact1 fact8 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact10 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic83 _ _ _ Shared01.fact157 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact185 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact188 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact14 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact193 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact175 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact173 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact17 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (sp8)) :=
  propLogic81 _ _ _ Shared00.fact243 («conditional_rule.sum-finitely-generated-homology» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact18 : ¬(TopologyByExample.AcyclicSpace (sp8)) :=
  propLogic6 _ _ fact17 (fun _ ↦ «conditional_rule.acyclic-implies-finitely-generated-homology» (X := (sp8)))
private theorem fact19 : ¬(ContractibleSpace (sp8)) :=
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (sp8)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact21 : CompactSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact445 Shared01.fact134 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact22 : LocallyCompactSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact474 Shared01.fact163 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact23 : SigmaCompactSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact487 Shared01.fact181 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact168 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact25 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic253 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact247 Shared01.fact155 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact26 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic218 _ _ _ _ _ _ _ Shared01.fact465 Shared01.fact178 Shared01.fact476 Shared01.fact453 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact28 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic132 _ _ _ Shared01.fact174 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact30 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared01.fact445 Shared01.fact134 Shared01.fact160 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact31 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic83 _ _ _ Shared01.fact156 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact32 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact152 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact33 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact151 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact34 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact150 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact35 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact36 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact447 Shared01.fact138 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact37 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact485 Shared01.fact180 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty (ℕ → Bool) := by
  have h78 : Nonempty (ℕ → Bool) := inferInstance
  exact h78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty (ℕ → unitInterval) := by
  have h80 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h80
private theorem fact40 : ¬(PreconnectedSpace (sp9)) :=
  have _h79 : Nonempty (ℕ → Bool) := condition38
  have _h81 : Nonempty (ℕ → unitInterval) := condition39
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h84 : Nonempty (ℕ → Bool) := condition38
  have _h85 : Nonempty (ℕ → unitInterval) := condition39
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact42 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact43 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact44 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic83 _ _ _ Shared01.fact157 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact45 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact46 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact47 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact185 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact188 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact51 : ¬(DiscreteTopology (sp9)) :=
  propLogic81 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact173 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact53 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact55 : CompactSpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact241 Shared01.fact134 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact56 : LocallyCompactSpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact281 Shared01.fact163 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact57 : SigmaCompactSpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact296 Shared01.fact181 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact58 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic82 _ _ _ Shared03.fact275 Shared01.fact159 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h124 : Nonempty (ℕ → Bool) := condition38
  have _h125 : Nonempty (ℕ → unitInterval) := condition39
  propLogic162 _ _ _ Shared03.fact284 Shared01.fact165 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact61 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact62 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic9 _ _ _ Shared03.fact368 Shared01.fact143 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic135 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact65 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared03.fact241 Shared01.fact134 Shared01.fact160 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact66 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic83 _ _ _ Shared01.fact156 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact67 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact152 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact151 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact69 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact150 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact70 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared01.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact71 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact245 Shared01.fact138 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact72 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact253 Shared01.fact180 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty ℕ := by
  have h153 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h153
  have h152 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h153
    exact (inferInstance))
  exact h152
private theorem fact74 : ¬(PreconnectedSpace (sp12)) :=
  have _h154 : Nonempty ℕ := condition73
  have _h155 : Nonempty (ℕ → unitInterval) := condition39
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact75 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h158 : Nonempty ℕ := condition73
  have _h159 : Nonempty (ℕ → unitInterval) := condition39
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact76 : LocallyConnectedSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact400 Shared01.fact165 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact78 : ¬(TopologyByExample.HasCountableDispersionSet (sp12)) :=
  propLogic83 _ _ _ Shared01.fact157 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact79 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp12)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact81 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact185 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact82 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact188 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact83 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact175 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact85 : ¬(DiscreteTopology (sp12)) :=
  propLogic83 _ _ _ Shared01.fact155 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact86 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact173 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact87 : ¬(ContractibleSpace (sp12)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact88 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact89 : ¬(CompactSpace (sp12)) :=
  propLogic81 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact90 : LocallyCompactSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact401 Shared01.fact163 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact91 : SigmaCompactSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact409 Shared01.fact181 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact92 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact148 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact93 : TopologyByExample.HasIsolatedPoint (sp12) :=
  propLogic189 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h198 : Nonempty ℕ := condition73
  have _h199 : Nonempty (ℕ → unitInterval) := condition39
  propLogic217 _ _ _ _ _ Shared03.fact413 Shared01.fact185 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact96 : TopologyByExample.CountableDenseHomogeneousSpace (sp12) :=
  propLogic9 _ _ _ Shared03.fact369 Shared01.fact143 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact98 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic135 _ _ _ Shared02.fact154 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact99 : SecondCountableTopology (sp12) :=
  propLogic79 _ _ _ Shared03.fact393 Shared01.fact178 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact100 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic83 _ _ _ Shared01.fact156 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h214 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h209 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact99 fact100 h214
  exact h209
private theorem fact102 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact152 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact103 : ¬(TopologyByExample.FiniteDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact151 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact104 : ¬(TopologyByExample.CountableDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact150 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact105 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared01.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact361 Shared01.fact138 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact407 Shared01.fact180 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact108 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic0 _ _ _ fact0 Shared01.fact186 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact109 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic5 _ _ Shared01.fact157 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact110 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact111 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic87 _ _ _ fact111 Shared01.fact182 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact113 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact114 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact115 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact116 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact117 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact118 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact119 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact120 : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) := TopologyByExample.HomotopyMore.earring
private theorem fact121 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-semilocally-simply-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact122 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic87 _ _ _ fact119 fact121 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact122 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact124 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact125 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact126 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact127 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact128 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic107 _ _ _ _ _ fact126 fact119 fact118 fact127 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact129 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.HawaiianEarring) := TopologyByExample.CWComplexes.hawaiianEarring_not_cw
private theorem fact130 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic78 _ _ _ fact115 fact130 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact132 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact133 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact134 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact135 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact136 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact137 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact138 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic9 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact139 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty TopologyByExample.HawaiianEarring := by
  have h270 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  exact h270
private theorem fact141 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  have _h271 : Nonempty TopologyByExample.HawaiianEarring := condition140
  propLogic25 _ _ fact137 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact142 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact143 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h277 : Nonempty TopologyByExample.HawaiianEarring := condition140
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact144 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic33 _ _ _ _ fact114 fact142 fact143 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact147 : TopologyByExample.EuclideanEmbeddable TopologyByExample.HawaiianEarring := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact148 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact149 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.HawaiianEarring) :=
  propLogic35 _ _ _ fact114 fact145 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact150 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic117 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact152 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact154 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic85 _ _ _ _ _ fact139 fact136 fact142 fact133 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact155 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact156 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic80 _ _ _ _ fact155 fact148 fact136 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact157 : NormalSpace TopologyByExample.HawaiianEarring :=
  propLogic8 _ _ _ fact126 fact119 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact158 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic31 _ _ _ fact157 fact155 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact159 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic9 _ _ _ fact118 fact137 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact160 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact161 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic32 _ _ _ Shared02.fact201 Shared02.fact216 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact162 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact163 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact164 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic87 _ _ _ fact163 Shared02.fact216 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact165 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ Shared02.fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h313 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h313
private theorem fact167 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h314 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  propLogic8 _ _ _ Shared02.fact208 Shared02.fact209 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact168 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact169 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact170 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic171 _ _ _ _ _ _ Shared02.fact206 Shared02.fact228 Shared02.fact208 Shared02.fact220 fact169 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact171 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact172 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact173 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared02.fact209 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact174 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h328 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h327 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic2 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact172 h328
    exact h327
private theorem fact176 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ _ Shared02.fact227 fact175 Shared02.fact210 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition177 : Nonempty (ℕ → ℕ) := by
  have h331 : Nonempty (ℕ → ℕ) := inferInstance
  exact h331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty ℝ := by
  have h335 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty (ℝ ⊕ ℝ) := by
  have h336 : Nonempty ℝ := condition178
  let : Nonempty ℝ := h336
  have h334 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  exact h334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition180 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := by
  have h337 : Nonempty (ℝ ⊕ ℝ) := condition179
  let : Nonempty (ℝ ⊕ ℝ) := h337
  have h333 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  exact h333
private theorem fact181 : ¬(PreconnectedSpace (sp11)) :=
  have _h332 : Nonempty (ℕ → ℕ) := condition177
  have _h338 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition180
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact182 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h341 : Nonempty (ℕ → ℕ) := condition177
  have _h342 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition180
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact183 : ¬(LocallyConnectedSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact184 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact185 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact513 Shared00.fact513 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact186 : T1Space (sp11) :=
  propLogic103 _ _ _ Shared02.fact266 fact185 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact517 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact188 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ fact187 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact189 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic0 _ _ _ fact186 fact188 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp11)))
private theorem fact190 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact515 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact191 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ fact190 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact192 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact519 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact193 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic69 _ _ _ fact192 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact194 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact525 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic69 _ _ _ fact194 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact197 : ¬(DiscreteTopology (sp11)) :=
  propLogic59 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact198 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact508 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact199 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic69 _ _ _ fact198 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact200 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact495 Shared00.fact495 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact201 : TopologyByExample.HasCountableDispersionSet (sp11) :=
  propLogic103 _ _ _ Shared00.fact40 fact200 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact202 : ¬(ContractibleSpace (sp11)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact204 : ¬(CompactSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact205 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact206 : ¬(SigmaCompactSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact506 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact208 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic69 _ _ _ fact207 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact209 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic256 _ _ Shared00.fact500 Shared00.fact500 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic72 _ _ _ Shared02.fact256 fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact211 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact505 Shared00.fact505 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h403 : Nonempty (ℕ → ℕ) := condition177
  have _h404 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition180
  propLogic151 _ _ _ Shared00.fact45 fact211 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact214 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic257 _ _ Shared00.fact485 Shared00.fact485 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact215 : TopologyByExample.CountableDenseHomogeneousSpace (sp11) :=
  propLogic56 _ _ _ Shared00.fact18 fact214 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic64 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h418 : (((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ ⊕ ℝ
      let Y : Type _ := ℝ ⊕ ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)))
    have h417 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic258 (CompactSpace (ℝ ⊕ ℝ)) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) Shared00.fact502 Shared00.fact502 Shared00.fact483 Shared00.fact483 h418
    exact h417
private theorem fact219 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact483 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h421 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder)))
    have h416 : ∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder := propLogic259 (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared00.fact43 fact218 Shared00.fact3 fact219 h421
    exact h416
private theorem fact221 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact491 Shared00.fact491 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact222 : TopologyByExample.EmbeddableInRealLine (sp11) :=
  propLogic103 _ _ _ Shared00.fact31 fact221 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact223 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact489 Shared00.fact489 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact224 : TopologyByExample.DimAtMostOneSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact26 fact223 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact225 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact493 Shared00.fact493 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact226 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact32 fact225 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact227 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact487 Shared00.fact487 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact228 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact21 fact227 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact522 Shared00.fact522 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact60 fact229 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact484 Shared00.fact484 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic103 _ _ _ Shared02.fact233 fact231 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact233 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact509 Shared00.fact509 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact234 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic103 _ _ _ Shared02.fact264 fact233 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition235 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h453 : Nonempty (ℕ → Bool) := condition38
  let : Nonempty (ℕ → Bool) := h453
  have h454 : Nonempty ℕ := condition73
  let : Nonempty ℕ := h454
  have h452 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h452
private theorem fact236 : ¬(PreconnectedSpace (sp7)) :=
  have _h451 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  have _h455 : Nonempty ((ℕ → Bool) × (ℕ)) := condition235
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact237 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h458 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  have _h459 : Nonempty ((ℕ → Bool) × (ℕ)) := condition235
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact238 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic69 _ _ _ Shared01.fact351 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact239 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact240 : T1Space (sp7) :=
  propLogic103 _ _ _ Shared02.fact214 Shared01.fact334 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact241 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact223 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact242 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact243 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact230 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact244 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact231 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact232 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact246 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact226 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact247 : ¬(DiscreteTopology (sp7)) :=
  propLogic59 _ _ _ fact164 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact248 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact224 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact249 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic103 _ _ _ fact165 Shared01.fact341 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact250 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact251 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact252 : ¬(CompactSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact202 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact253 : LocallyCompactSpace (sp7) :=
  propLogic103 _ _ _ Shared02.fact220 Shared01.fact349 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact254 : SigmaCompactSpace (sp7) :=
  propLogic103 _ _ _ Shared02.fact229 Shared01.fact364 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact255 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact222 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic72 _ _ _ Shared02.fact217 Shared01.fact344 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact257 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h500 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  have _h501 : Nonempty ((ℕ → Bool) × (ℕ)) := condition235
  propLogic202 _ _ _ Shared02.fact221 Shared01.fact351 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact258 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact259 : SecondCountableTopology (sp7) :=
  propLogic103 _ _ _ Shared02.fact227 Shared01.fact332 («conditional_rule.sum-second-countable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact260 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35 _ _ _ Shared02.fact208 fact168 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact261 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic59 _ _ _ fact260 («conditional_rule.sum-open-orbits» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact262 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic117 _ _ _ fact259 fact261 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp7)))
private theorem fact263 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact264 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact225 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h518 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h517 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic259 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact172 Shared01.fact345 Shared02.fact202 Shared01.fact308 h518
    exact h517
private theorem fact266 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic103 _ _ _ Shared02.fact209 Shared01.fact335 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact267 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic103 _ _ _ fact173 Shared01.fact327 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact268 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic103 _ _ _ fact174 Shared01.fact336 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact269 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic103 _ _ _ Shared02.fact210 Shared01.fact320 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact270 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic103 _ _ _ fact176 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact271 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic103 _ _ _ Shared02.fact206 Shared01.fact311 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact272 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic103 _ _ _ Shared02.fact228 Shared01.fact361 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact273 : ¬(PreconnectedSpace (sp10)) :=
  have _h534 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  have _h535 : Nonempty (ℕ → ℕ) := condition177
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact274 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h538 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  have _h539 : Nonempty (ℕ → ℕ) := condition177
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact275 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic83 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact276 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact277 : T1Space (sp10) :=
  propLogic79 _ _ _ Shared02.fact214 Shared02.fact266 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact278 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact223 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic0 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact230 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact231 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact232 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic83 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact284 : ¬(DiscreteTopology (sp10)) :=
  propLogic83 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact285 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact224 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact286 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic79 _ _ _ fact165 Shared00.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact287 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact288 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact289 : ¬(CompactSpace (sp10)) :=
  propLogic83 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact290 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic83 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact291 : ¬(SigmaCompactSpace (sp10)) :=
  propLogic83 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic81 _ _ _ Shared02.fact222 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact293 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic82 _ _ _ Shared02.fact217 Shared02.fact256 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact294 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h580 : Nonempty (Set.Ico (0 : ℝ) 1) := condition166
  have _h581 : Nonempty (ℕ → ℕ) := condition177
  propLogic220 _ _ _ Shared02.fact221 Shared00.fact45 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact295 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic191 _ _ _ _ _ _ _ _ _ _ Shared02.fact228 Shared02.fact264 Shared02.fact220 Shared02.fact255 fact170 («conditional_rule.sum-lc-nlc-symmetry» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact297 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact298 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic132 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h592 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := ℕ → ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h591 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := propLogic260 (CompactSpace (Set.Ico (0 : ℝ) 1)) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) fact172 Shared00.fact43 Shared02.fact202 Shared00.fact3 h592
    exact h591
private theorem fact300 : TopologyByExample.EmbeddableInRealLine (sp10) :=
  propLogic79 _ _ _ Shared02.fact209 Shared00.fact31 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact301 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic79 _ _ _ fact173 Shared00.fact26 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact302 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic79 _ _ _ fact174 Shared00.fact32 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact303 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact210 Shared00.fact21 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic79 _ _ _ fact176 Shared00.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact206 Shared02.fact233 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact306 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact228 Shared02.fact264 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition307 : Nonempty Circle := by
  have h608 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition308 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := by
  have h610 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
  exact h610
private theorem fact309 : ¬(PreconnectedSpace (sp3)) :=
  have _h609 : Nonempty Circle := condition307
  have _h611 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact310 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h614 : Nonempty Circle := condition307
  have _h615 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact311 : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint
private theorem fact312 : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact313 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := TopologyByExample.Spaces.HighDimDispersionPolishSpace.isCompletelyMetrizableSpace
private theorem fact314 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact315 : CompletelyRegularSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact316 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) := TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_dimAtMostOneSpace
private theorem fact317 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic5 _ _ fact316 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact318 : ¬(IndiscreteTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact319 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic35 _ _ _ fact315 fact318 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact320 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic20 _ _ _ fact312 fact319 (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact321 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic83 _ _ _ fact320 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact322 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact309 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact323 : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact324 : T2Space TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact325 : T1Space TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact326 : T1Space (sp3) :=
  propLogic79 _ _ _ Shared02.fact42 fact325 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact327 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact328 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact329 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact330 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact331 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact332 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact333 : ¬(DiscreteTopology (sp3)) :=
  propLogic81 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact334 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact335 : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact336 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic79 _ _ _ Shared02.fact29 fact335 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact337 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact338 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact309 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact339 : ParacompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact340 : NormalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic9 _ _ _ fact339 fact324 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact341 : ¬(CompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic90 _ _ _ _ fact340 fact312 fact319 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact342 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ _ fact341 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact343 : ¬(Subsingleton TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic5 _ _ fact318 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact344 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic93 _ _ _ _ fact324 fact312 fact343 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact345 : ¬(LocallyCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact346 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic83 _ _ _ fact345 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact347 : RegularSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact348 : TopologyByExample.PunctiformSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic14 _ _ _ fact324 fact312 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact349 : PreconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact350 : ¬(ZeroDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic37 _ _ _ fact349 fact318 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact351 : ¬(SigmaCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic94 _ _ _ _ _ fact347 fact325 fact348 fact350 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact352 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic83 _ _ _ fact351 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact353 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact354 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic33 _ _ _ _ fact349 fact325 fact343 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact355 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic82 _ _ _ Shared02.fact31 fact354 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact356 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h702 : Nonempty Circle := condition307
  have _h703 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic220 _ _ _ Shared02.fact34 fact320 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact357 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact358 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := TopologyByExample.Spaces.HighDimDispersionPolishSpace.separableSpace
private theorem fact359 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic67 _ _ _ _ _ fact349 fact324 fact348 fact343 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) (h4 := h4))
private theorem fact360 : SecondCountableTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic8 _ _ _ fact323 fact358 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact361 : BaireSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact362 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic60 _ _ _ _ fact311 fact325 fact343 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic91 _ _ _ _ _ fact349 fact360 fact361 fact362 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact364 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic223 _ _ _ _ _ _ _ _ _ _ Shared02.fact14 fact358 Shared02.fact33 fact359 fact363 («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact365 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact366 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact367 : SecondCountableTopology (sp3) :=
  propLogic79 _ _ _ Shared02.fact15 fact360 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact368 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h728 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h723 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact367 fact368 h728
  exact h723
private theorem fact370 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic83 _ _ _ fact316 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact371 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) := TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_weaklyInfiniteDimensional
private theorem fact372 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic0 _ _ _ fact340 fact371 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact373 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ fact372 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact374 : PerfectlyNormalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact375 : CompletelyNormalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact376 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic62 _ _ _ _ fact360 fact375 fact371 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact377 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ fact376 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact378 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ fact371 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact379 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ Shared02.fact6 fact313 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact380 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ Shared02.fact14 fact358 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact381 : ¬(PreconnectedSpace (sp2)) :=
  have _h750 : Nonempty (ℕ → Bool) := condition38
  have _h751 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact382 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h754 : Nonempty (ℕ → Bool) := condition38
  have _h755 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact383 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact384 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact385 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact384 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact386 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic28 _ _ _ fact312 fact324 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact387 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic103 _ _ _ Shared03.fact434 fact386 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact388 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic37 _ _ _ fact349 fact343 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact389 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic69 _ _ _ fact388 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact390 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic5 _ _ fact388 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact391 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic69 _ _ _ fact390 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact392 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact350 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact393 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact394 : ¬(DiscreteTopology (sp2)) :=
  propLogic59 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact395 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic103 _ _ _ Shared00.fact111 fact348 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact396 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic103 _ _ _ Shared03.fact384 fact335 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact397 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact398 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact381 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact399 : ¬(CompactSpace (sp2)) :=
  propLogic69 _ _ _ fact341 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact400 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ fact345 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact401 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic69 _ _ _ fact351 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact402 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact403 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic72 _ _ _ Shared03.fact275 fact354 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact404 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h800 : Nonempty (ℕ → Bool) := condition38
  have _h801 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic204 _ _ _ _ _ Shared03.fact250 fact388 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact405 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact406 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic206 _ _ _ _ _ _ _ _ _ _ Shared03.fact253 fact358 Shared03.fact281 fact359 fact363 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact407 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact408 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact409 : SecondCountableTopology (sp2) :=
  propLogic103 _ _ _ Shared03.fact289 fact360 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact410 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic5 _ _ fact316 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact411 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic69 _ _ _ fact410 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h818 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h811 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact409 fact411 h818
  exact h811
private theorem fact413 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic69 _ _ _ fact316 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact414 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact372 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact415 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact376 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact416 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact371 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic103 _ _ _ Shared03.fact245 fact313 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact418 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic103 _ _ _ Shared03.fact253 fact358 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition419 : Nonempty (OnePoint ℕ) := by
  have h834 : Nonempty (OnePoint ℕ) := inferInstance
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition420 : Nonempty (ℕ × OnePoint ℕ) := by
  have h833 : Nonempty ℕ := condition73
  let : Nonempty ℕ := h833
  have h835 : Nonempty (OnePoint ℕ) := condition419
  let : Nonempty (OnePoint ℕ) := h835
  have h832 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h832
private theorem fact421 : ¬(PreconnectedSpace (sp1)) :=
  have _h836 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h837 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic59 _ _ _ Shared02.fact109 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact422 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h841 : Nonempty ℕ := condition73
  have _h842 : Nonempty (OnePoint ℕ) := condition419
  propLogic109 _ _ _ Shared00.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact423 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h844 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h845 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic59 _ _ _ fact422 («conditional_rule.product-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact424 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h848 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h849 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic59 _ _ _ Shared02.fact144 («conditional_rule.product-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact425 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic150 _ _ _ Shared02.fact163 fact343 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact426 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact427 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact169 fact386 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact428 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h858 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h859 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic69 _ _ _ fact388 («conditional_rule.product-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact429 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h862 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h863 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic69 _ _ _ fact390 («conditional_rule.product-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h866 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h867 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic69 _ _ _ fact350 («conditional_rule.product-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact431 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic32 _ _ _ fact323 fact350 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact432 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h872 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h873 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic69 _ _ _ fact431 («conditional_rule.product-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact433 : ¬(DiscreteTopology (sp1)) :=
  have _h876 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic52 _ _ Shared02.fact116 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact434 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact152 fact348 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact435 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  have _h881 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h882 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic207 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact111 Shared02.fact164 fact335 («conditional_rule.product-cds-polish-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact436 : ¬(ContractibleSpace (ℕ × OnePoint ℕ)) :=
  propLogic109 _ _ _ Shared00.fact15 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact437 : ¬(ContractibleSpace (sp1)) :=
  propLogic59 _ _ _ fact436 («conditional_rule.product-contractible» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact438 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic64 _ _ _ Shared02.fact123 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact439 : ¬(CompactSpace (sp1)) :=
  have _h891 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h892 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic59 _ _ _ Shared02.fact97 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact440 : ¬(LocallyCompactSpace (sp1)) :=
  have _h895 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h896 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic63 _ _ _ fact345 («conditional_rule.product-locally-compact-factors» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact441 : ¬(SigmaCompactSpace (sp1)) :=
  have _h899 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h900 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic69 _ _ _ fact351 («conditional_rule.product-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact442 : TopologyByExample.NowhereLocallyCompactSpace (sp1) :=
  propLogic104 _ _ _ fact359 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact443 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic69 _ _ _ fact354 («conditional_rule.product-has-isolated-point» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact444 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h907 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h908 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact164 fact349 fact362 («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact445 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact446 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h913 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h914 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact164 Shared02.fact162 fact349 fact360 fact362 («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact447 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact445 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact448 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h919 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h920 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic64 _ _ _ Shared02.fact155 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact449 : SecondCountableTopology (sp1) :=
  propLogic56 _ _ _ Shared02.fact159 fact360 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact450 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h926 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h927 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic63 _ _ _ fact410 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h929 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h922 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact449 fact450 h929
  exact h922
private theorem fact452 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h931 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h932 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic63 _ _ _ fact316 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact453 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h935 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h936 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic63 _ _ _ fact372 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact454 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h939 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h940 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic63 _ _ _ fact376 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact455 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h943 : Nonempty (ℕ × OnePoint ℕ) := condition420
  have _h944 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition308
  propLogic63 _ _ _ fact371 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact456 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact106 fact313 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact457 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact162 fact358 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact458 : ¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have _h952 : Nonempty (ℝ ⊕ ℝ) := condition179
  have _h953 : Nonempty (ℝ ⊕ ℝ) := condition179
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact459 : ¬(PreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact458 («conditional_rule.countable-power-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact460 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have _h958 : Nonempty (ℝ ⊕ ℝ) := condition179
  have _h959 : Nonempty (ℝ ⊕ ℝ) := condition179
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact461 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact460 («conditional_rule.countable-power-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact462 : ¬(LocallyConnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic17 _ _ _ fact458 («conditional_rule.countable-power-locally-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact463 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic6 _ _ fact459 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem fact464 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic120 _ _ _ fact190 («conditional_rule.countable-power-not-cds-of-not-td» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact465 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic5 _ _ fact464 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem fact466 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact467 : ¬(TotallyDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact190 («conditional_rule.countable-power-totally-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact468 : ¬(TotallySeparatedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact192 («conditional_rule.countable-power-totally-separated» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact469 : ¬(ZeroDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact194 («conditional_rule.countable-power-zero-dimensional» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact470 : ¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic255 _ _ Shared00.fact490 («conditional_rule.sum-discrete» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact471 : ¬(Subsingleton ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic5 _ _ fact470 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact472 : ¬(TopologyByExample.ScatteredSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic10 _ _ fact471 («conditional_rule.countable-power-scattered» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact473 : ¬(DiscreteTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic10 _ _ fact471 («conditional_rule.countable-power-discrete» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact474 : ¬(TopologyByExample.PunctiformSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic7 _ _ fact198 («conditional_rule.countable-power-punctiform-reflection» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact475 : ¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact476 : ¬(ContractibleSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic7 _ _ fact475 («conditional_rule.countable-power-contractible-reflection» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact477 : ¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic5 _ _ fact458 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact478 : ¬(TopologyByExample.FixedPointProperty (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic13 _ _ _ _ fact477 («conditional_rule.countable-power-polish-clauses» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact479 : ¬(CompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic1 _ _ fact219 («conditional_rule.countable-power-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact480 : ¬(LocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic17 _ _ _ fact219 («conditional_rule.countable-power-locally-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact481 : ¬(SigmaCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic18 _ _ fact219 («conditional_rule.countable-power-sigma-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact482 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic15 _ _ _ _ fact219 («conditional_rule.countable-power-polish-clauses» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact483 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic16 _ _ fact482 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem fact484 : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic261 _ _ _ _ _ fact211 fact221 fact214 fact209 (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h4 := h4))
private theorem fact485 : TopologyByExample.HomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact486 : SecondCountableTopology (ℝ ⊕ ℝ) :=
  propLogic75 _ _ Shared02.fact433 Shared02.fact433 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact487 : SecondCountableTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ fact486 fact486 («conditional_rule.sum-second-countable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact488 : T2Space (ℝ ⊕ ℝ) :=
  propLogic75 _ _ Shared02.fact438 Shared02.fact438 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact489 : T2Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ fact488 fact488 («conditional_rule.sum-t2» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact490 : LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ Shared00.fact504 Shared00.fact504 («conditional_rule.sum-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact491 : TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic262 _ _ _ _ _ _ fact487 fact214 fact484 fact489 fact490 (fun _ _ _ _ _ ↦ «conditional_rule.locally-compact-homogeneous-cdh-implies-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact492 : TopologyByExample.BihomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact493 : T2Space (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic3 _ _ fact489 («conditional_rule.countable-power-t2» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact494 : SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic3 _ _ fact487 («conditional_rule.countable-power-second-countable» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact495 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic75 _ _ Shared02.fact430 Shared02.fact430 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
private theorem fact496 : RegularSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic254 _ _ fact495 fact495 («conditional_rule.sum-regular» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact497 : RegularSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic3 _ _ fact496 («conditional_rule.countable-power-regular» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact498 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic3 _ _ fact231 («conditional_rule.countable-power-completely-metrizable» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact499 : BaireSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic2 _ _ fact498 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem fact500 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic179 _ _ _ _ _ _ _ _ fact493 fact494 fact485 fact497 fact499 fact474 fact462 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) (h7 := h7))
private theorem fact501 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic263 _ _ _ _ fact221 fact484 fact190 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h3 := h3))
private theorem fact502 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic21 _ _ fact501 («conditional_rule.countable-power-admits-compatible-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact503 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic20 _ _ _ Shared02.fact401 Shared02.fact418 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
private theorem fact504 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic264 _ _ fact503 fact503 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact505 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic196 _ _ fact504 fact504 («conditional_rule.sum-hfpp-reflects» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact506 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic7 _ _ fact505 («conditional_rule.countable-power-hfpp-reflects» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact507 : ¬(TopologyByExample.RigidSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic89 _ _ _ fact506 fact502 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) (h2 := h2))
private theorem fact508 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic222 _ _ _ fact190 («conditional_rule.countable-power-not-cds-of-not-td» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) := by
  have h1057 : (SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) → (∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := by
    clear * -
    let X : Type _ := ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
    intro h1 h2
    let : SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
  have h1054 : ¬(∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) (∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) (SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) fact494 fact508 h1057
  exact h1054
private theorem fact510 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic71 _ _ _ _ _ fact489 fact187 («conditional_rule.countable-power-closed-arc-dimension» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact511 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic6 _ _ fact510 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem fact512 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic70 _ _ _ _ _ fact489 fact187 («conditional_rule.countable-power-closed-arc-dimension» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact513 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic249 _ _ _ _ _ fact489 fact187 («conditional_rule.countable-power-closed-arc-dimension» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact514 : TopologicalSpace.SeparableSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic3 _ _ fact233 («conditional_rule.countable-power-separable» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition515 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h1070 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h1070
private theorem fact516 : ¬(PreconnectedSpace (sp5)) :=
  have _h1069 : Nonempty Circle := condition307
  have _h1071 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact517 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1074 : Nonempty Circle := condition307
  have _h1075 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact518 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact121 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact519 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact516 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact520 : T1Space (sp5) :=
  propLogic79 _ _ _ Shared02.fact42 Shared01.fact107 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact521 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact522 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact520 fact521 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact523 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact524 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact526 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact527 : ¬(DiscreteTopology (sp5)) :=
  propLogic81 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact528 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact529 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic79 _ _ _ Shared02.fact29 Shared01.fact117 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact530 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact531 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact516 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact532 : ¬(CompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact102 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact533 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact120 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact534 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact127 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact535 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact536 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic82 _ _ _ Shared02.fact31 Shared01.fact118 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact537 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h1116 : Nonempty Circle := condition307
  have _h1117 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic220 _ _ _ Shared02.fact34 Shared01.fact121 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact538 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact537 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact539 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic223 _ _ _ _ _ _ _ _ _ _ Shared02.fact14 Shared01.fact105 Shared02.fact33 Shared01.fact123 Shared01.fact110 («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact540 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact538 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact541 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact542 : SecondCountableTopology (sp5) :=
  propLogic79 _ _ _ Shared02.fact15 Shared01.fact106 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact543 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h1132 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h1127 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact542 fact543 h1132
  exact h1127
private theorem fact545 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact98 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact546 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact12 Shared01.fact111 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact547 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact17 Shared01.fact113 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact548 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact46 Shared01.fact131 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact549 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact6 Shared01.fact88 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact550 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact14 Shared01.fact105 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition551 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h1147 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1147
private theorem fact552 : ¬(PreconnectedSpace (sp0)) :=
  have _h1146 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  have _h1148 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition551
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact553 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1151 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  have _h1152 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition551
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact554 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact121 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact555 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact552 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact556 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic83 _ _ _ Shared03.fact95 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact557 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact556 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact558 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic79 _ _ _ Shared01.fact129 Shared03.fact107 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact559 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact128 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact560 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact130 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact125 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact562 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact126 («conditional_rule.sum-scattered» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact563 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ Shared01.fact116 («conditional_rule.sum-discrete» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact564 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact430 («conditional_rule.sum-punctiform» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact565 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact553 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact566 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact552 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact567 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact568 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact120 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact569 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact127 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact570 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact391 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact571 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic82 _ _ _ Shared01.fact118 Shared03.fact426 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact572 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1191 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  have _h1192 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition551
  propLogic213 _ _ _ _ _ Shared01.fact120 Shared03.fact101 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact573 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact572 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact574 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic214 _ _ _ _ _ _ _ _ _ _ Shared01.fact105 Shared03.fact104 Shared01.fact123 Shared03.fact101 Shared01.fact110 («conditional_rule.sum-nlc-lc-symmetry» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact575 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact576 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic135 _ _ _ Shared01.fact124 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact577 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ Shared01.fact106 Shared03.fact86 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact578 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic81 _ _ _ Shared01.fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1207 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1202 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact577 fact578 h1207
  exact h1202
private theorem fact580 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic81 _ _ _ Shared01.fact98 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact581 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared01.fact111 Shared02.fact381 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact582 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared01.fact113 Shared02.fact382 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact583 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared01.fact131 Shared02.fact399 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact584 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ Shared01.fact88 Shared03.fact81 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact585 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ Shared01.fact105 Shared03.fact104 («conditional_rule.sum-separable» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact586 : ¬(PreconnectedSpace (sp4)) :=
  have _h1221 : Nonempty (ℕ → Bool) := condition38
  have _h1222 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact587 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1225 : Nonempty (ℕ → Bool) := condition38
  have _h1226 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact588 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact589 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact586 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact590 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact591 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact434 Shared01.fact129 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact592 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact128 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact593 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact130 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact125 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact595 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact596 : ¬(DiscreteTopology (sp4)) :=
  propLogic59 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact597 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic103 _ _ _ Shared00.fact111 Shared01.fact122 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact598 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic103 _ _ _ Shared03.fact384 Shared01.fact117 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact599 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact587 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact600 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact586 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact601 : ¬(CompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact102 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact602 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact120 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact603 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact127 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact604 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact605 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic72 _ _ _ Shared03.fact275 Shared01.fact118 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact606 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1265 : Nonempty (ℕ → Bool) := condition38
  have _h1266 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic204 _ _ _ _ _ Shared03.fact250 Shared01.fact128 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact607 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact606 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact608 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic206 _ _ _ _ _ _ _ _ _ _ Shared03.fact253 Shared01.fact105 Shared03.fact281 Shared01.fact123 Shared01.fact110 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact609 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact607 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact610 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact611 : SecondCountableTopology (sp4) :=
  propLogic103 _ _ _ Shared03.fact289 Shared01.fact106 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact612 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ Shared01.fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h1281 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h1276 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact611 fact612 h1281
  exact h1276
private theorem fact614 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact98 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact615 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact380 Shared01.fact111 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact616 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact257 Shared01.fact113 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact617 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact417 Shared01.fact131 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact618 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact245 Shared01.fact88 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact619 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact253 Shared01.fact105 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact620 : ¬(PreconnectedSpace (sp6)) :=
  have _h1295 : Nonempty ℕ := condition73
  have _h1296 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic59 _ _ _ Shared02.fact108 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact621 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h1299 : Nonempty ℕ := condition73
  have _h1300 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic59 _ _ _ Shared00.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact622 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h1303 : Nonempty ℕ := condition73
  have _h1304 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic69 _ _ _ Shared01.fact121 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact623 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic150 _ _ _ Shared02.fact107 Shared01.fact108 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact624 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact623 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact625 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact167 Shared01.fact129 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact626 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h1313 : Nonempty ℕ := condition73
  have _h1314 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic69 _ _ _ Shared01.fact128 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact627 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h1317 : Nonempty ℕ := condition73
  have _h1318 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic69 _ _ _ Shared01.fact130 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1321 : Nonempty ℕ := condition73
  have _h1322 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic69 _ _ _ Shared01.fact125 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact629 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h1325 : Nonempty ℕ := condition73
  have _h1326 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic69 _ _ _ Shared01.fact126 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact630 : ¬(DiscreteTopology (sp6)) :=
  have _h1329 : Nonempty ℕ := condition73
  propLogic52 _ _ Shared01.fact116 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact631 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic56 _ _ _ Shared02.fact150 Shared01.fact122 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact632 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h1334 : Nonempty ℕ := condition73
  have _h1335 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic207 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact371 Shared03.fact413 Shared01.fact117 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact633 : ¬(ContractibleSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact15 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact634 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic64 _ _ _ Shared02.fact122 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact635 : ¬(CompactSpace (sp6)) :=
  have _h1342 : Nonempty ℕ := condition73
  have _h1343 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic59 _ _ _ Shared03.fact359 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact636 : ¬(LocallyCompactSpace (sp6)) :=
  have _h1346 : Nonempty ℕ := condition73
  have _h1347 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic63 _ _ _ Shared01.fact120 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact637 : ¬(SigmaCompactSpace (sp6)) :=
  have _h1350 : Nonempty ℕ := condition73
  have _h1351 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic69 _ _ _ Shared01.fact127 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact638 : TopologyByExample.NowhereLocallyCompactSpace (sp6) :=
  propLogic104 _ _ _ Shared01.fact123 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact639 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic69 _ _ _ Shared01.fact118 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact640 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1358 : Nonempty ℕ := condition73
  have _h1359 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact413 Shared01.fact104 Shared01.fact109 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact641 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact640 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact642 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h1364 : Nonempty ℕ := condition73
  have _h1365 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact413 Shared03.fact407 Shared01.fact104 Shared01.fact106 Shared01.fact109 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact643 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact641 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact644 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h1370 : Nonempty ℕ := condition73
  have _h1371 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic64 _ _ _ Shared02.fact154 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact645 : SecondCountableTopology (sp6) :=
  propLogic56 _ _ _ Shared03.fact393 Shared01.fact106 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact646 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h1377 : Nonempty ℕ := condition73
  have _h1378 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic63 _ _ _ Shared01.fact114 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h1380 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h1373 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact645 fact646 h1380
  exact h1373
private theorem fact648 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h1382 : Nonempty ℕ := condition73
  have _h1383 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition515
  propLogic63 _ _ _ Shared01.fact98 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact649 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic209 _ _ _ _ _ _ _ _ Shared03.fact357 Shared01.fact111 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact650 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic56 _ _ _ Shared03.fact372 Shared01.fact113 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact651 : NormalSpace (sp6) :=
  have _h1391 : Nonempty ℕ := condition73
  propLogic210 _ _ _ Shared03.fact357 Shared01.fact95 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact652 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic31 _ _ _ fact651 fact649 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact653 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic56 _ _ _ Shared03.fact361 Shared01.fact88 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact654 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic56 _ _ _ Shared03.fact407 Shared01.fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact5, fact6, fact7, fact9, fact11, fact8, fact12, fact13, fact14, fact15, fact3, fact16, fact10, fact19, fact20, fact21, fact22, fact23, fact24, fact2, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact8) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact3) (dec_false fact16) (dec_false fact10) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_true fact2) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact36, fact37⟩, realises33⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact40, fact41, fact42, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact44, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact44) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact71, fact72⟩, realises38⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact74, fact75, fact76, fact77, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact78, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact101, fact100, fact102, fact103, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact78) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_true fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact101) (dec_false fact100) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact106, fact107⟩, realises43⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨Shared01.fact141, Shared01.fact171, Shared01.fact165, fact108, fact109, Shared01.fact186, Shared01.fact185, Shared01.fact188, Shared01.fact193, Shared01.fact175, Shared01.fact155, Shared01.fact173, Shared01.fact157, Shared01.fact142, fact110, Shared01.fact134, Shared01.fact163, Shared01.fact181, Shared01.fact168, Shared01.fact159, Shared01.fact158, Shared01.fact132, Shared01.fact143, fact112, Shared01.fact174, Shared01.fact160, Shared01.fact156, Shared01.fact152, Shared01.fact151, Shared01.fact150, Shared01.fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true Shared01.fact141) (dec_true Shared01.fact171) (dec_true Shared01.fact165) (dec_false fact108) (dec_false fact109) (dec_false Shared01.fact186) (dec_false Shared01.fact185) (dec_false Shared01.fact188) (dec_false Shared01.fact193) (dec_false Shared01.fact175) (dec_false Shared01.fact155) (dec_false Shared01.fact173) (dec_false Shared01.fact157) (dec_true Shared01.fact142) (dec_true fact110) (dec_true Shared01.fact134) (dec_true Shared01.fact163) (dec_true Shared01.fact181) (dec_false Shared01.fact168) (dec_false Shared01.fact159) (dec_true Shared01.fact158) (dec_true Shared01.fact132) (dec_true Shared01.fact143) (dec_false fact112) (dec_false Shared01.fact174) (dec_false Shared01.fact160) (dec_false Shared01.fact156) (dec_false Shared01.fact152) (dec_false Shared01.fact151) (dec_false Shared01.fact150) (dec_false Shared01.fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨Shared01.fact138, Shared01.fact180⟩, realises46⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact114, fact113, fact117, fact122, fact123, fact121, fact124, fact125, fact128, fact131, fact130, fact132, fact133, fact134, fact135, fact126, fact138, fact139, fact141, fact144, fact145, fact146, fact150, fact151, fact152, fact127, fact153, fact154, fact155, fact156, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact114) (dec_true fact113) (dec_true fact117) (dec_false fact122) (dec_false fact123) (dec_false fact121) (dec_false fact124) (dec_false fact125) (dec_false fact128) (dec_false fact131) (dec_false fact130) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_true fact126) (dec_true fact138) (dec_true fact139) (dec_false fact141) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact127) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_true fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact159, fact160⟩, realises120⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared02.fact208, Shared02.fact207, Shared02.fact221, fact161, fact162, Shared02.fact223, Shared02.fact230, Shared02.fact231, Shared02.fact232, Shared02.fact226, fact164, Shared02.fact224, fact165, fact167, Shared02.fact212, Shared02.fact202, Shared02.fact220, Shared02.fact229, Shared02.fact222, Shared02.fact217, fact168, fact169, fact170, fact171, Shared02.fact225, fact172, Shared02.fact209, fact173, fact174, Shared02.fact210, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared02.fact208) (dec_true Shared02.fact207) (dec_true Shared02.fact221) (dec_false fact161) (dec_false fact162) (dec_false Shared02.fact223) (dec_false Shared02.fact230) (dec_false Shared02.fact231) (dec_false Shared02.fact232) (dec_false Shared02.fact226) (dec_false fact164) (dec_false Shared02.fact224) (dec_true fact165) (dec_true fact167) (dec_false Shared02.fact212) (dec_false Shared02.fact202) (dec_true Shared02.fact220) (dec_true Shared02.fact229) (dec_false Shared02.fact222) (dec_false Shared02.fact217) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false Shared02.fact225) (dec_true fact172) (dec_true Shared02.fact209) (dec_true fact173) (dec_true fact174) (dec_true Shared02.fact210) (dec_true fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared02.fact206, Shared02.fact228⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact181, fact182, fact183, fact184, fact189, fact188, fact191, fact193, fact195, fact196, fact197, fact199, fact201, fact202, fact203, fact204, fact205, fact206, fact208, fact210, fact212, fact213, fact215, fact216, fact217, fact220, fact222, fact224, fact226, fact228, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact189) (dec_false fact188) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact213) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_true fact220) (dec_true fact222) (dec_true fact224) (dec_true fact226) (dec_true fact228) (dec_true fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact232, fact234⟩, realises176⟩
-- 0000000000001000110000000111111: sum(half-open-interval, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact236, fact237, fact238, fact239, fact242, fact241, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  Core.mk_realises 2114129920 (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact242) (dec_false fact241) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact271, fact272⟩, realises224⟩
-- 0000000000001000000000000111111: sum(half-open-interval, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) := ⟨fact273, fact274, fact275, fact276, fact279, fact278, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  Core.mk_realises 2113933312 (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact279) (dec_false fact278) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact305, fact306⟩, realises225⟩
-- 0000000000001000000000000000000: sum(circle, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact309, fact310, fact321, fact322, fact328, fact327, fact329, fact330, fact331, fact332, fact333, fact334, fact336, fact337, fact338, fact342, fact346, fact352, fact353, fact355, fact356, fact357, fact364, fact365, fact366, fact369, fact368, fact370, fact373, fact377, fact378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact309) (dec_false fact310) (dec_false fact321) (dec_false fact322) (dec_false fact328) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact342) (dec_false fact346) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact369) (dec_false fact368) (dec_false fact370) (dec_false fact373) (dec_false fact377) (dec_false fact378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact379, fact380⟩, realises230⟩
-- 0000010000011000000000000000000: sum(cantor-set, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact381, fact382, fact383, fact384, fact385, fact387, fact389, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact412, fact411, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (6176 : Nat).testBit i.val) :=
  Core.mk_realises 6176 (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact387) (dec_false fact389) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact412) (dec_false fact411) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6176 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact417, fact418⟩, realises231⟩
-- 0000010000011000001000000000000: product(discrete-naturals-times-opc-discrete-naturals, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact421, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact432, fact433, fact434, fact435, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact451, fact450, fact452, fact453, fact454, fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (268320 : Nat).testBit i.val) :=
  Core.mk_realises 268320 (dec_false fact421) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact451) (dec_false fact450) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268320 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact456, fact457⟩, realises232⟩
-- 0000000000000000001011010000000: countable-power(four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (¬(PreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ContractibleSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) := ⟨fact459, fact461, fact462, fact463, fact465, fact466, fact467, fact468, fact469, fact472, fact473, fact474, fact464, fact476, fact478, fact479, fact480, fact481, fact482, fact483, fact485, fact492, fact500, fact502, fact507, fact509, fact508, fact511, fact510, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (11796480 : Nat).testBit i.val) :=
  Core.mk_realises 11796480 (dec_false fact459) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact464) (dec_false fact476) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact483) (dec_true fact485) (dec_true fact492) (dec_false fact500) (dec_true fact502) (dec_false fact507) (dec_false fact509) (dec_false fact508) (dec_false fact511) (dec_false fact510) (dec_false fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11796480 : Nat).testBit i.val) :=
  ⟨(ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact498, fact514⟩, realises238⟩
-- 0000000000001000000000000000111: sum(circle, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact516, fact517, fact518, fact519, fact522, fact521, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact544, fact543, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879052288 : Nat).testBit i.val) :=
  Core.mk_realises 1879052288 (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact522) (dec_false fact521) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact544) (dec_false fact543) (dec_false fact545) (dec_true fact546) (dec_true fact547) (dec_true fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879052288 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact549, fact550⟩, realises243⟩
-- 0000010000000000000000000000111: sum(finite-erdos-star, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness247 : (¬(PreconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact552, fact553, fact554, fact555, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact556, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact579, fact578, fact580, fact581, fact582, fact583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises247 : Core.studyRow ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (1879048224 : Nat).testBit i.val) :=
  Core.mk_realises 1879048224 (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact557) (dec_true fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact556) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact579) (dec_false fact578) (dec_false fact580) (dec_true fact581) (dec_true fact582) (dec_true fact583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact584, fact585⟩, realises247⟩
-- 0000010000011000000000000000111: sum(cantor-set, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact613, fact612, fact614, fact615, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879054368 : Nat).testBit i.val) :=
  Core.mk_realises 1879054368 (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact613) (dec_false fact612) (dec_false fact614) (dec_true fact615) (dec_true fact616) (dec_true fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879054368 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact618, fact619⟩, realises253⟩
-- 0000010000011000001000000000111: product(discrete-naturals, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact647, fact646, fact648, fact649, fact650, fact652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879316512 : Nat).testBit i.val) :=
  Core.mk_realises 1879316512 (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact647) (dec_false fact646) (dec_false fact648) (dec_true fact649) (dec_true fact650) (dec_true fact652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879316512 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact653, fact654⟩, realises257⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
