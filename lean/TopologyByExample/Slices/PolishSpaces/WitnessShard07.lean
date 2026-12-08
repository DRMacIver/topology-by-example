/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
import TopologyByExample.Slices.PolishSpaces.WitnessShared02
import TopologyByExample.Slices.PolishSpaces.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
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
private noncomputable abbrev sp0 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp1 := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)
private noncomputable abbrev sp2 := ((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp4 := (ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp5 := (ℕ) × (TopologyByExample.HilbertCubeWithTail)
private theorem fact0 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact10 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact1 : ¬(PreconnectedSpace (sp4)) :=
  have _h4 : Nonempty (ℕ → ℕ) := inferInstance
  have _h5 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact0 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact11 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h10 : Nonempty (ℕ → ℕ) := inferInstance
  have _h11 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ _ Shared01.fact10 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact5 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h16 : Nonempty (ℕ → ℕ) := inferInstance
  have _h17 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact4 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact7 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic101 _ _ _ fact7 Shared01.fact101 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h28 : Nonempty (ℕ → ℕ) := inferInstance
  have _h29 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact116 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h32 : Nonempty (ℕ → ℕ) := inferInstance
  have _h33 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact111 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h36 : Nonempty (ℕ → ℕ) := inferInstance
  have _h37 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact117 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h40 : Nonempty (ℕ → ℕ) := inferInstance
  have _h41 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact118 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h46 : Nonempty (ℕ → ℕ) := inferInstance
  have _h47 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact14 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact16 : ¬(DiscreteTopology (sp4)) :=
  have _h50 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic85 _ _ fact6 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact17 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h53 : Nonempty (ℕ → ℕ) := inferInstance
  have _h54 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact112 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact18 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact19 : BaireSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact20 : T1Space (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact42 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact21 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic56 _ _ _ _ Shared01.fact4 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact22 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic57 _ _ fact21 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h67 : Nonempty (ℕ → ℕ) := inferInstance
  have _h68 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic46 _ _ _ _ _ _ _ _ _ _ _ _ _ fact19 fact20 fact22 Shared01.fact111 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact24 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic24 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
private theorem fact25 : ¬(ContractibleSpace (sp4)) :=
  propLogic55 _ _ _ fact24 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact26 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic76 _ _ _ _ Shared01.fact20 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic82 _ _ _ fact26 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact4 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact29 : ¬(CompactSpace (sp4)) :=
  have _h81 : Nonempty (ℕ → ℕ) := inferInstance
  have _h82 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact28 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact31 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h88 : Nonempty (ℕ → ℕ) := inferInstance
  have _h89 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact30 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact32 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ fact31 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact33 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact34 : ¬(SigmaCompactSpace (sp4)) :=
  have _h95 : Nonempty (ℕ → ℕ) := inferInstance
  have _h96 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact33 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact35 : TopologyByExample.NowhereLocallyCompactSpace (sp4) :=
  propLogic116 _ _ _ fact21 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic55 _ _ _ fact22 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact37 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact36 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h105 : Nonempty (ℕ → ℕ) := inferInstance
  have _h106 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ _ fact37 Shared01.fact87 Shared01.fact103 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic24 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact40 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact13 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact41 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h113 : Nonempty (ℕ → ℕ) := inferInstance
  have _h114 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ _ _ _ _ _ _ _ _ _ _ _ fact37 fact40 Shared01.fact87 Shared01.fact90 Shared01.fact103 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact42 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic24 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact43 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact33 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic62 _ _ _ _ _ _ fact18 fact40 fact43 fact21 fact6 (fun _ _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact45 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h123 : Nonempty (ℕ → ℕ) := inferInstance
  have _h124 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic82 _ _ _ fact44 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact46 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h127 : Nonempty (ℕ → ℕ) := inferInstance
  have _h128 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic111 _ _ _ _ _ Shared01.fact82 Shared01.fact104 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact47 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h131 : Nonempty (ℕ → ℕ) := inferInstance
  have _h132 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact97 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact48 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h135 : Nonempty (ℕ → ℕ) := inferInstance
  have _h136 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact95 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact49 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h139 : Nonempty (ℕ → ℕ) := inferInstance
  have _h140 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact94 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact50 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h143 : Nonempty (ℕ → ℕ) := inferInstance
  have _h144 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact92 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact51 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h147 : Nonempty (ℕ → ℕ) := inferInstance
  have _h148 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic14 _ _ _ fact18 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic14 _ _ _ fact40 Shared01.fact115 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact54 : ¬(PreconnectedSpace (sp3)) :=
  have _h155 : Nonempty (ℕ → Bool) := inferInstance
  have _h156 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h159 : Nonempty (ℕ → Bool) := inferInstance
  have _h160 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact56 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact57 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic55 _ _ _ fact56 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ fact54 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact59 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic48 _ _ _ Shared01.fact98 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact60 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact116 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact62 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact111 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact63 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact117 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact64 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact118 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact66 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic55 _ _ _ fact65 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact68 : ¬(DiscreteTopology (sp3)) :=
  propLogic55 _ _ _ fact67 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact112 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : ¬(ContractibleSpace (sp3)) :=
  propLogic24 _ _ fact55 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact71 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact72 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact73 : CompactSpace (sp3) :=
  propLogic79 _ _ _ fact72 Shared01.fact82 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact75 : RegularSpace (sp3) :=
  propLogic79 _ _ _ fact74 Shared01.fact93 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact77 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic79 _ _ _ fact76 Shared01.fact105 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact75 fact77 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact79 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact80 : SigmaCompactSpace (sp3) :=
  propLogic79 _ _ _ fact79 Shared01.fact109 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact81 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact83 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact84 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact85 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact81 fact83 fact79 fact84 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact86 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic55 _ _ _ fact85 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact88 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact87 fact67 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact89 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic54 _ _ _ fact88 Shared01.fact102 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact90 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h231 : Nonempty (ℕ → Bool) := inferInstance
  have _h232 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ fact90 Shared01.fact87 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact93 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact94 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h239 : Nonempty (ℕ → Bool) := inferInstance
  have _h240 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ fact93 Shared01.fact115 fact90 Shared01.fact87 Shared01.fact89 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact95 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact96 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact97 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact98 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact99 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact72 fact96 fact97 fact98 fact88 fact67 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic82 _ _ _ fact99 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ fact72 Shared01.fact82 Shared01.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic48 _ _ _ Shared01.fact97 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact95 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact94 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact105 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact92 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact91 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ fact82 Shared01.fact80 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ fact93 Shared01.fact115 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact109 : ¬(PreconnectedSpace (sp2)) :=
  have h272 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h272
  have _h271 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  have _h273 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h277 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h277
  have _h276 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  have _h278 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact56 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact112 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact111 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact109 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact114 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic43 _ _ _ Shared01.fact98 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact115 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact116 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact116 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact117 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact111 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact117 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact118 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact121 : ¬(DiscreteTopology (sp2)) :=
  propLogic43 _ _ _ Shared01.fact96 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact112 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact123 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact110 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact125 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact72 Shared03.fact43 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact126 : CompactSpace (sp2) :=
  propLogic64 _ _ _ fact125 Shared01.fact82 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : RegularSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact74 Shared03.fact70 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact128 : RegularSpace (sp2) :=
  propLogic64 _ _ _ fact127 Shared01.fact93 («conditional_rule.sum-regular» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact129 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact76 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact130 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic64 _ _ _ fact129 Shared01.fact105 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact131 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact128 fact130 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact132 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact79 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact133 : SigmaCompactSpace (sp2) :=
  propLogic64 _ _ _ fact132 Shared01.fact109 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact110 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact135 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact136 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic138 _ _ _ fact135 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact90 Shared03.fact68 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact138 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h336 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h336
  have _h335 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  have _h337 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic146 _ _ _ _ _ _ _ _ _ _ _ fact137 Shared01.fact87 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact138 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact140 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact93 Shared03.fact73 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact141 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have h345 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h345
  have _h344 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  have _h346 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic147 _ _ _ _ _ _ _ _ _ _ _ fact140 Shared01.fact115 fact137 Shared01.fact87 Shared01.fact89 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact139 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact143 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic63 _ _ _ Shared01.fact113 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact144 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic148 _ _ _ _ _ fact125 Shared01.fact82 Shared01.fact104 («conditional_rule.sum-linearly-orderable-compact» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact145 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic43 _ _ _ Shared01.fact97 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact95 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact94 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact148 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact92 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact149 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ Shared01.fact91 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact82 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic64 _ _ _ fact150 Shared01.fact80 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic64 _ _ _ fact140 Shared01.fact115 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (Bool))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(PreconnectedSpace (sp1)) :=
  have h372 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h372
  have _h371 : Nonempty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h374 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h374
  have _h373 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h374
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h378 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h378
  have _h377 : Nonempty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h380 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h380
  have _h379 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h380
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact155 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic139 _ _ _ Shared03.fact107 Shared03.fact91 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact156 : LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact155 Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact157 : LocallyConnectedSpace (sp1) :=
  propLogic64 _ _ _ fact156 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact153 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact159 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact160 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact159 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ fact160 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact118 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact163 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact164 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact166 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact117 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact167 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact166 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact167 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact169 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact119 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact170 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact169 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ fact170 («conditional_rule.sum-totally-separated» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact172 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact121 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact173 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact172 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact173 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact176 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact175 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ fact176 («conditional_rule.sum-scattered» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact178 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact179 : ¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact178 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ fact179 («conditional_rule.sum-discrete» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact163 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact182 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact181 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ fact182 («conditional_rule.sum-punctiform» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact184 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact154 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact185 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact186 : ¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic48 _ _ _ Shared02.fact78 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(CompactSpace (sp1)) :=
  propLogic47 _ _ _ fact186 («conditional_rule.sum-compact» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact188 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic48 _ _ _ Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ fact188 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact190 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ fact189 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact191 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic52 _ _ Shared03.fact84 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact192 : SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact191 Shared02.fact92 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : SigmaCompactSpace (sp1) :=
  propLogic64 _ _ _ fact192 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact195 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h464 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h464
  have _h463 : Nonempty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h466 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h466
  have _h465 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h466
    exact (inferInstance))
  propLogic59 _ _ _ _ _ fact167 Shared03.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact198 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact114 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact199 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact198 Shared02.fact99 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact91 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact201 : T1Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact202 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact203 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic31 _ _ _ _ fact200 fact201 fact202 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic54 _ _ _ fact203 Shared02.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact113 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact206 : SecondCountableTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact205 Shared02.fact100 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : T2Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact101 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact208 : T2Space ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact207 Shared02.fact88 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact87 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact210 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact211 : BaireSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact210 Shared02.fact76 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact212 : ¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic24 _ _ fact188 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))))
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic115 _ _ _ _ _ _ fact192 fact206 fact208 fact211 fact212 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))))
private theorem fact214 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact199 Shared03.fact73 fact204 Shared03.fact44 fact213 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact197 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact217 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ fact206 Shared03.fact72 («conditional_rule.sum-second-countable» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact219 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact218 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ fact219 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h515 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h508 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact217 fact220 h515
  exact h508
private theorem fact222 : RegularSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact110 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact223 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact85 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact224 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact225 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact226 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact227 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ _ _ fact205 fact225 fact226 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact228 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic30 _ _ _ _ fact205 fact222 fact227 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact229 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact228 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact230 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact229 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact231 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic47 _ _ _ fact230 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact228 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact233 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact232 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact227 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact235 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact234 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact236 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact226 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact237 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact236 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact238 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact209 Shared02.fact75 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ fact238 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact240 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ fact199 Shared03.fact73 («conditional_rule.sum-separable» (X := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) (Y := (Bool)))
private theorem fact241 : ¬(PreconnectedSpace (sp5)) :=
  have h554 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h554
  have _h553 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h554
    exact (inferInstance))
  have _h555 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ Shared01.fact10 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact242 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h559 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h559
  have _h558 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h559
    exact (inferInstance))
  have _h560 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ Shared01.fact11 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact243 : LocallyConnectedSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact30 Shared01.fact107 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic101 _ _ _ Shared01.fact9 Shared01.fact101 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact245 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have h570 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h570
  have _h569 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h570
    exact (inferInstance))
  have _h571 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact116 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact247 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have h575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h575
  have _h574 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h575
    exact (inferInstance))
  have _h576 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact111 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact248 : ¬(TotallySeparatedSpace (sp5)) :=
  have h580 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h580
  have _h579 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h580
    exact (inferInstance))
  have _h581 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact117 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h585 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h585
  have _h584 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h585
    exact (inferInstance))
  have _h586 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact118 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact250 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have h590 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h590
  have _h589 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h590
    exact (inferInstance))
  have _h591 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic48 _ _ _ Shared01.fact114 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact251 : ¬(DiscreteTopology (sp5)) :=
  have h595 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h595
  have _h594 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h595
    exact (inferInstance))
  propLogic85 _ _ Shared01.fact96 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact252 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have h599 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h599
  have _h598 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h599
    exact (inferInstance))
  have _h600 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact112 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact253 : SigmaCompactSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact40 Shared01.fact109 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact254 : RegularSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact27 Shared01.fact93 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact255 : T1Space (sp5) :=
  propLogic14 _ _ _ Shared01.fact42 Shared01.fact100 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact256 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have h611 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h611
  have _h610 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h611
    exact (inferInstance))
  have _h612 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact95 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact257 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic113 _ _ _ _ _ fact253 fact254 fact255 fact256 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp5)))
private theorem fact258 : ¬(ContractibleSpace (sp5)) :=
  propLogic55 _ _ _ Shared01.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact259 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic82 _ _ _ Shared01.fact20 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact260 : ¬(CompactSpace (sp5)) :=
  have h621 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h621
  have _h620 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h621
    exact (inferInstance))
  have _h622 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ Shared01.fact4 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact261 : LocallyCompactSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact29 Shared01.fact106 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic54 _ _ _ Shared01.fact31 Shared01.fact110 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact263 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic48 _ _ _ Shared01.fact102 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h632 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h632
  have _h631 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h632
    exact (inferInstance))
  have _h633 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact36 Shared01.fact87 Shared01.fact103 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic24 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have h639 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h639
  have _h638 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h639
    exact (inferInstance))
  have _h640 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact36 Shared01.fact13 Shared01.fact87 Shared01.fact90 Shared01.fact103 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic24 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have h646 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h646
  have _h645 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h646
    exact (inferInstance))
  have _h647 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic82 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact269 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have h651 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h651
  have _h650 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h651
    exact (inferInstance))
  have _h652 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic111 _ _ _ _ _ Shared01.fact82 Shared01.fact104 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact270 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have h656 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h656
  have _h655 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h656
    exact (inferInstance))
  have _h657 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact97 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact271 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have h661 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h661
  have _h660 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h661
    exact (inferInstance))
  have _h662 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact94 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact272 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have h666 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h666
  have _h665 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h666
    exact (inferInstance))
  have _h667 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact92 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact273 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have h671 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h671
  have _h670 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h671
    exact (inferInstance))
  have _h672 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact5 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact275 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact13 Shared01.fact115 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact276 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact200 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact277 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact276 Shared02.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact278 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact108 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact279 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact278 Shared02.fact82 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact280 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact279 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact281 : ¬(LocallyConnectedSpace (sp0)) :=
  have h690 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h690
  have h691 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h691
  have _h689 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h692 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact24 («conditional_rule.product-locally-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact282 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h697 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic85 _ _ fact178 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact283 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact282 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact284 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic84 _ _ _ fact283 Shared02.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact285 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact286 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h705 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h705
  have h706 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h706
  have _h704 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h707 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact40 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact287 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h711 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h711
  have h712 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h712
  have _h710 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h713 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact35 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact288 : ¬(TotallySeparatedSpace (sp0)) :=
  have h717 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h717
  have h718 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h718
  have _h716 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h719 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact41 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h723 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h723
  have h724 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h724
  have _h722 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h725 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact43 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact290 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h729 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h729
  have h730 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h730
  have _h728 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h731 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact38 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact291 : ¬(DiscreteTopology (sp0)) :=
  have _h734 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic85 _ _ fact282 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact292 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h738 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h738
  have h739 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h739
  have _h737 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h740 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic63 _ _ _ Shared02.fact36 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact293 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact209 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact294 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact295 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact201 Shared02.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact296 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact203 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact297 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h752 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h752
  have h753 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h753
  have _h751 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h754 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ fact294 fact295 fact296 Shared02.fact35 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact298 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact299 : ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic79 _ _ _ fact298 Shared02.fact84 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact300 : ContractibleSpace (sp0) :=
  propLogic64 _ _ _ fact299 Shared02.fact12 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact301 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic49 _ _ _ Shared02.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact302 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic86 _ _ _ fact301 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact303 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h766 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h767 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ _ _ Shared02.fact78 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact304 : ¬(CompactSpace (sp0)) :=
  have h770 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h770
  have h771 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h771
  have _h769 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h772 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ fact303 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact305 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h777 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h778 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ _ _ Shared02.fact77 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact306 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h781 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h781
  have h782 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h782
  have _h780 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h783 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ fact305 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact307 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact306 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact308 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact191 Shared02.fact92 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact309 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact308 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ _ _ _ fact207 fact210 fact191 fact298 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact311 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic54 _ _ _ fact310 Shared02.fact98 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact312 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic58 _ _ _ fact311 Shared02.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact313 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic43 _ _ _ Shared02.fact28 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact314 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact207 Shared02.fact88 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact315 : T2Space (sp0) :=
  propLogic1 _ _ _ fact314 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact316 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ _ fact315 fact307 fact312 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact317 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact316 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact318 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact205 Shared02.fact100 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact319 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact318 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact293 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact321 : BaireSpace (sp0) :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ _ fact309 fact319 fact315 fact321 fact307 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact317 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h820 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h820
  have h821 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h821
  have _h819 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h822 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic63 _ _ _ Shared02.fact37 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact325 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h826 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h826
  have h827 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h827
  have _h825 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h828 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic150 _ _ _ _ _ Shared02.fact1 Shared02.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact326 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h832 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h833 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact163 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact327 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h836 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h836
  have h837 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h837
  have _h835 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h838 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic84 _ _ _ fact326 Shared02.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact328 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h842 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h843 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact229 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact329 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h846 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h846
  have h847 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h847
  have _h845 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h848 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact328 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact330 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h852 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h853 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact228 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact331 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h856 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h856
  have h857 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h857
  have _h855 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h858 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact330 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact332 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h862 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h863 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact227 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact333 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h866 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h866
  have h867 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h867
  have _h865 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h868 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact332 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact334 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h872 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h873 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact226 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact335 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h876 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h876
  have h877 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h877
  have _h875 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h878 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact334 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact336 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact198 Shared02.fact99 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact337 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact336 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact338 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ Shared01.fact88 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact339 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic122 _ _ _ _ Shared01.fact80 Shared01.fact115 Shared01.fact98 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact340 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ Shared01.fact98 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact341 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic24 _ _ Shared01.fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact342 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic24 _ _ fact341 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact1, fact3, fact5, fact8, fact9, fact10, fact11, fact12, fact13, fact15, fact16, fact17, fact23, fact25, fact27, fact29, fact32, fact34, fact35, fact36, fact38, fact39, fact41, fact42, fact45, fact46, fact47, fact48, fact49, fact50, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact32) (dec_false fact34) (dec_true fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact52, fact53⟩, realises10⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact54, fact55, fact57, fact58, fact60, fact61, fact62, fact63, fact64, fact66, fact68, fact69, fact59, fact70, fact71, fact73, fact78, fact80, fact86, fact89, fact91, fact92, fact94, fact95, fact100, fact101, fact102, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_false fact69) (dec_false fact59) (dec_false fact70) (dec_false fact71) (dec_true fact73) (dec_true fact78) (dec_true fact80) (dec_false fact86) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact107, fact108⟩, realises26⟩
-- 0000000000000001110100000000000: sum(sum(cantor-set, finite-discrete), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact109, fact110, fact112, fact113, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact114, fact123, fact124, fact126, fact131, fact133, fact134, fact136, fact138, fact139, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact114) (dec_false fact123) (dec_false fact124) (dec_true fact126) (dec_true fact131) (dec_true fact133) (dec_false fact134) (dec_true fact136) (dec_false fact138) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (Bool)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact151, fact152⟩, realises30⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact153, fact154, fact157, fact158, fact162, fact165, fact168, fact171, fact174, fact177, fact180, fact183, fact161, fact184, fact185, fact187, fact190, fact193, fact194, fact195, fact196, fact197, fact214, fact215, fact216, fact221, fact220, fact231, fact233, fact235, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact153) (dec_false fact154) (dec_true fact157) (dec_false fact158) (dec_false fact162) (dec_false fact165) (dec_false fact168) (dec_false fact171) (dec_false fact174) (dec_false fact177) (dec_false fact180) (dec_false fact183) (dec_false fact161) (dec_false fact184) (dec_false fact185) (dec_false fact187) (dec_false fact190) (dec_true fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact221) (dec_false fact220) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact239, fact240⟩, realises69⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact257, fact258, fact259, fact260, fact261, fact253, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact256, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_true fact253) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact256) (dec_false fact271) (dec_false fact272) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact274, fact275⟩, realises71⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact277, fact280, fact281, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact297, fact300, fact302, fact304, fact307, fact309, fact312, fact313, fact316, fact317, fact322, fact323, fact324, fact325, fact327, fact329, fact331, fact333, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact277) (dec_true fact280) (dec_false fact281) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact297) (dec_true fact300) (dec_false fact302) (dec_false fact304) (dec_false fact307) (dec_true fact309) (dec_false fact312) (dec_false fact313) (dec_false fact316) (dec_false fact317) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_false fact333) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact320, fact337⟩, realises102⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨Shared01.fact87, fact338, Shared01.fact107, fact339, fact340, Shared01.fact116, Shared01.fact111, Shared01.fact117, Shared01.fact118, Shared01.fact114, Shared01.fact96, Shared01.fact112, Shared01.fact98, Shared01.fact88, Shared01.fact86, Shared01.fact82, Shared01.fact106, Shared01.fact109, Shared01.fact110, Shared01.fact102, Shared01.fact103, fact341, Shared01.fact89, fact342, Shared01.fact113, Shared01.fact104, Shared01.fact97, Shared01.fact95, Shared01.fact94, Shared01.fact92, Shared01.fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true Shared01.fact87) (dec_true fact338) (dec_true Shared01.fact107) (dec_false fact339) (dec_false fact340) (dec_false Shared01.fact116) (dec_false Shared01.fact111) (dec_false Shared01.fact117) (dec_false Shared01.fact118) (dec_false Shared01.fact114) (dec_false Shared01.fact96) (dec_false Shared01.fact112) (dec_false Shared01.fact98) (dec_true Shared01.fact88) (dec_true Shared01.fact86) (dec_true Shared01.fact82) (dec_true Shared01.fact106) (dec_true Shared01.fact109) (dec_false Shared01.fact110) (dec_false Shared01.fact102) (dec_false Shared01.fact103) (dec_false fact341) (dec_false Shared01.fact89) (dec_false fact342) (dec_false Shared01.fact113) (dec_false Shared01.fact104) (dec_false Shared01.fact97) (dec_false Shared01.fact95) (dec_false Shared01.fact94) (dec_false Shared01.fact92) (dec_false Shared01.fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨Shared01.fact80, Shared01.fact115⟩, realises109⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
