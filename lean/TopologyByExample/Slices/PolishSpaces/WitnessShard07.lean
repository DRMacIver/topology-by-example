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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesKeller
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
private noncomputable abbrev sp0 := (ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev sp1 := (Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev sp2 := ((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp4 := (TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp5 := (ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp6 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))
private noncomputable abbrev sp7 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp8 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))
private noncomputable abbrev sp9 := (OnePoint (ℕ)) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp10 := (ℕ → Bool) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp11 := (Bool) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp12 := (ℕ) ⊕ (ℕ → unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → Bool) := by
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h4 : Nonempty (ℕ → Bool) := condition0
  let : Nonempty (ℕ → Bool) := h4
  have h2 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h6 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h6
private theorem fact3 : ¬(PreconnectedSpace (sp2)) :=
  have _h5 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h7 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic61 _ _ _ Shared00.fact370 («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h10 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h11 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic61 _ _ _ Shared00.fact371 («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact5 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h14 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h15 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic61 _ _ _ Shared00.fact417 («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6 : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic2 _ _ Shared00.fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic120 _ _ _ fact6 Shared01.fact97 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h24 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h25 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic63 _ _ _ Shared01.fact114 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h28 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h29 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic63 _ _ _ Shared01.fact108 («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h32 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h33 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic63 _ _ _ Shared01.fact115 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h36 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h37 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic63 _ _ _ Shared01.fact116 («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h40 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h41 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic63 _ _ _ Shared01.fact111 («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  have _h44 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic39 _ _ Shared00.fact399 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h47 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h48 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact109 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact16 : SigmaCompactSpace (sp2) :=
  propLogic5 _ _ _ Shared00.fact425 Shared01.fact113 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact17 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact91 Shared00.fact112 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact18 : RegularSpace (sp2) :=
  propLogic5 _ _ _ fact17 Shared01.fact101 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact19 : T1Space (sp2) :=
  propLogic5 _ _ _ Shared00.fact409 Shared01.fact96 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact20 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h60 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h61 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact92 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact21 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic113 _ _ _ _ _ fact16 fact18 fact19 fact20 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp2)))
private theorem fact22 : ¬(ContractibleSpace (sp2)) :=
  propLogic61 _ _ _ Shared00.fact372 («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic121 _ _ _ Shared00.fact403 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact24 : ¬(CompactSpace (sp2)) :=
  have _h69 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h70 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic61 _ _ _ Shared00.fact364 («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact25 : LocallyCompactSpace (sp2) :=
  propLogic5 _ _ _ Shared00.fact414 Shared01.fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact26 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ _ Shared00.fact420 Shared01.fact107 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact27 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic63 _ _ _ Shared01.fact98 («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h79 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h80 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic243 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact429 Shared01.fact84 Shared01.fact99 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact29 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h85 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h86 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic244 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact429 Shared00.fact423 Shared01.fact84 Shared01.fact86 Shared01.fact99 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact31 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h91 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h92 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact110 («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact33 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h95 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h96 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic245 _ _ _ _ _ Shared01.fact78 Shared01.fact100 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact34 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h99 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h100 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact94 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact35 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h103 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h104 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact91 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h107 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h108 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact88 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact37 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h111 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h112 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic123 _ _ _ Shared01.fact87 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact38 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic5 _ _ _ Shared00.fact368 Shared01.fact79 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact39 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic5 _ _ _ Shared00.fact423 Shared01.fact112 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact40 : ¬(PreconnectedSpace (sp3)) :=
  have _h119 : Nonempty (ℕ → Bool) := condition0
  have _h120 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h123 : Nonempty (ℕ → Bool) := condition0
  have _h124 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact42 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact43 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact44 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic37 _ _ _ Shared01.fact95 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact45 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact114 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact47 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact108 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact115 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact116 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact51 : ¬(DiscreteTopology (sp3)) :=
  propLogic42 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact109 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53 : ¬(ContractibleSpace (sp3)) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact55 : CompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact44 Shared01.fact78 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact56 : LocallyCompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact81 Shared01.fact103 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact57 : SigmaCompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact96 Shared01.fact113 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic43 _ _ _ Shared03.fact67 Shared01.fact98 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h164 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h164
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h163 : Nonempty (ℕ → Bool) := condition0
  have _h165 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition60
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact100 Shared01.fact84 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h170 : Nonempty (ℕ → Bool) := condition0
  have _h171 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition60
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact95 Shared01.fact112 Shared03.fact100 Shared01.fact84 Shared01.fact85 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact66 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared03.fact44 Shared01.fact78 Shared01.fact100 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic37 _ _ _ Shared01.fact94 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact68 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact92 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact91 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact88 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact71 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared01.fact87 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact72 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact40 Shared01.fact79 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact95 Shared01.fact112 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact75 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic222 _ _ _ _ Shared01.fact79 Shared01.fact112 Shared01.fact95 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic2 _ _ Shared01.fact95 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic3 _ _ Shared01.fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact79 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty (ℕ → ℕ) := by
  have h204 : Nonempty (ℕ → ℕ) := inferInstance
  exact h204
private theorem fact81 : ¬(PreconnectedSpace (sp5)) :=
  have _h205 : Nonempty (ℕ → ℕ) := condition80
  have _h206 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic42 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h209 : Nonempty (ℕ → ℕ) := condition80
  have _h210 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic42 _ _ _ Shared02.fact15 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h213 : Nonempty (ℕ → ℕ) := condition80
  have _h214 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic42 _ _ _ Shared02.fact48 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic2 _ _ Shared02.fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact85 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic40 _ _ _ fact84 Shared01.fact97 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h223 : Nonempty (ℕ → ℕ) := condition80
  have _h224 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic37 _ _ _ Shared01.fact114 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h227 : Nonempty (ℕ → ℕ) := condition80
  have _h228 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic37 _ _ _ Shared01.fact108 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h231 : Nonempty (ℕ → ℕ) := condition80
  have _h232 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic37 _ _ _ Shared01.fact115 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h235 : Nonempty (ℕ → ℕ) := condition80
  have _h236 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic37 _ _ _ Shared01.fact116 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h239 : Nonempty (ℕ → ℕ) := condition80
  have _h240 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic42 _ _ _ Shared02.fact52 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : ¬(DiscreteTopology (sp5)) :=
  have _h243 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic39 _ _ Shared02.fact31 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact93 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h246 : Nonempty (ℕ → ℕ) := condition80
  have _h247 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ Shared01.fact109 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact94 : BaireSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared02.fact6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact95 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h252 : Nonempty (ℕ → ℕ) := condition80
  have _h253 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic101 _ _ _ _ _ _ _ _ _ _ _ _ _ fact94 Shared02.fact34 Shared02.fact45 Shared01.fact108 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact96 : ¬(ContractibleSpace (sp5)) :=
  propLogic42 _ _ _ Shared02.fact16 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact97 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic38 _ _ _ Shared02.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(CompactSpace (sp5)) :=
  have _h260 : Nonempty (ℕ → ℕ) := condition80
  have _h261 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic42 _ _ _ Shared02.fact3 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(LocallyCompactSpace (sp5)) :=
  have _h264 : Nonempty (ℕ → ℕ) := condition80
  have _h265 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic38 _ _ _ Shared02.fact47 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : ¬(SigmaCompactSpace (sp5)) :=
  have _h268 : Nonempty (ℕ → ℕ) := condition80
  have _h269 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic42 _ _ _ Shared02.fact53 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : TopologyByExample.NowhereLocallyCompactSpace (sp5) :=
  propLogic204 _ _ _ Shared02.fact22 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic42 _ _ _ Shared02.fact45 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h276 : Nonempty (ℕ → ℕ) := condition80
  have _h277 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact43 Shared01.fact84 Shared01.fact99 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h282 : Nonempty (ℕ → ℕ) := condition80
  have _h283 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact43 Shared02.fact19 Shared01.fact84 Shared01.fact86 Shared01.fact99 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h288 : Nonempty (ℕ → ℕ) := condition80
  have _h289 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic38 _ _ _ Shared02.fact51 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h292 : Nonempty (ℕ → ℕ) := condition80
  have _h293 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic200 _ _ _ _ _ Shared01.fact78 Shared01.fact100 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h296 : Nonempty (ℕ → ℕ) := condition80
  have _h297 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ Shared01.fact94 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h300 : Nonempty (ℕ → ℕ) := condition80
  have _h301 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ Shared01.fact92 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h304 : Nonempty (ℕ → ℕ) := condition80
  have _h305 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ Shared01.fact91 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact112 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h308 : Nonempty (ℕ → ℕ) := condition80
  have _h309 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ Shared01.fact88 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h312 : Nonempty (ℕ → ℕ) := condition80
  have _h313 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ Shared01.fact87 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic36 _ _ _ Shared02.fact6 Shared01.fact79 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic36 _ _ _ Shared02.fact19 Shared01.fact112 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty TopologyByExample.MetricFan := by
  have h320 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty (ℕ → unitInterval) := by
  have h322 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h322
private theorem fact118 : ¬(PreconnectedSpace (sp4)) :=
  have _h321 : Nonempty TopologyByExample.MetricFan := condition116
  have _h323 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact119 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h326 : Nonempty TopologyByExample.MetricFan := condition116
  have _h327 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact120 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact148 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact121 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact122 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic63 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact124 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact125 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact126 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact128 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact129 : ¬(DiscreteTopology (sp4)) :=
  propLogic63 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact130 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact131 : ¬(ContractibleSpace (sp4)) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact132 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact133 : ¬(CompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact288 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact134 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact304 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact135 : SigmaCompactSpace (sp4) :=
  propLogic60 _ _ _ Shared03.fact297 Shared00.fact168 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact137 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic173 _ _ _ Shared01.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact138 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h366 : Nonempty TopologyByExample.MetricFan := condition116
  have _h367 : Nonempty (ℕ → unitInterval) := condition117
  propLogic152 _ _ _ Shared01.fact148 Shared00.fact152 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact139 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact140 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic210 _ _ _ _ _ _ _ Shared03.fact300 Shared00.fact165 Shared03.fact292 Shared01.fact136 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact142 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic123 _ _ _ Shared00.fact161 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact143 : SecondCountableTopology (sp4) :=
  propLogic60 _ _ _ Shared03.fact300 Shared00.fact165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact144 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic63 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h382 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h377 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact143 fact144 h382
  exact h377
private theorem fact146 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact147 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact148 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact149 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic60 _ _ _ Shared03.fact294 Shared00.fact126 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact151 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic60 _ _ _ Shared03.fact327 Shared00.fact167 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact152 : T1Space (sp9) :=
  propLogic60 _ _ _ Shared02.fact334 Shared00.fact171 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact153 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic173 _ _ _ Shared01.fact195 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact154 : ¬(DiscreteTopology (sp9)) :=
  propLogic63 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact155 : ¬(Subsingleton (sp9)) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp9)))
private theorem fact156 : ¬(PreconnectedSpace (sp9)) :=
  propLogic249 _ _ _ _ fact152 fact153 fact155 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact157 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact158 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared02.fact347 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact159 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact160 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic13 _ _ _ fact152 fact159 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact161 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic63 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact162 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact163 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact164 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact166 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact167 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact168 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact189 («conditional_rule.sum-finitely-generated-homology» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact169 : ¬(TopologyByExample.AcyclicSpace (sp9)) :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.acyclic-implies-finitely-generated-homology» (X := (sp9)))
private theorem fact170 : ¬(ContractibleSpace (sp9)) :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (sp9)))
private theorem fact171 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact172 : CompactSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact307 Shared00.fact122 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact173 : LocallyCompactSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact343 Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact174 : SigmaCompactSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact357 Shared00.fact168 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact175 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact176 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic174 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact195 Shared00.fact142 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact177 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic210 _ _ _ _ _ _ _ Shared02.fact332 Shared00.fact165 Shared02.fact345 Shared02.fact318 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic3 _ _ fact177 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact180 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic123 _ _ _ Shared00.fact161 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact181 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic131 _ _ _ _ _ Shared02.fact307 Shared00.fact122 Shared00.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact182 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic63 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact183 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact184 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact185 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact186 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact309 Shared00.fact126 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact188 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact355 Shared00.fact167 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition189 : Nonempty ℕ := by
  have h474 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h474
  have h473 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h474
    exact (inferInstance))
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h472 : Nonempty (ℕ → Bool) := condition0
  let : Nonempty (ℕ → Bool) := h472
  have h475 : Nonempty ℕ := condition189
  let : Nonempty ℕ := h475
  have h471 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h471
private theorem fact191 : ¬(PreconnectedSpace (sp7)) :=
  have _h470 : Nonempty (ℕ → unitInterval) := condition117
  have _h476 : Nonempty ((ℕ → Bool) × (ℕ)) := condition190
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact192 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h479 : Nonempty (ℕ → unitInterval) := condition117
  have _h480 : Nonempty ((ℕ → Bool) × (ℕ)) := condition190
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact193 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic157 _ _ _ Shared03.fact273 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact194 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact195 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic155 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact196 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact197 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact198 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact199 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact201 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact202 : ¬(DiscreteTopology (sp7)) :=
  propLogic155 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact203 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact204 : ¬(ContractibleSpace (sp7)) :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact205 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact206 : ¬(CompactSpace (sp7)) :=
  propLogic157 _ _ _ Shared03.fact240 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact207 : LocallyCompactSpace (sp7) :=
  propLogic156 _ _ _ Shared00.fact150 Shared03.fact272 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact208 : SigmaCompactSpace (sp7) :=
  propLogic156 _ _ _ Shared00.fact168 Shared03.fact282 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic206 _ _ _ Shared00.fact146 Shared03.fact268 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h519 : Nonempty (ℕ → unitInterval) := condition117
  have _h520 : Nonempty ((ℕ → Bool) × (ℕ)) := condition190
  propLogic241 _ _ _ Shared00.fact152 Shared03.fact273 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact213 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
private theorem fact214 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic19 _ _ _ fact213 Shared03.fact244 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic160 _ _ _ Shared00.fact161 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact217 : SecondCountableTopology (sp7) :=
  propLogic156 _ _ _ Shared00.fact165 Shared03.fact256 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact218 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic155 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h535 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h530 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact217 fact218 h535
  exact h530
private theorem fact220 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact221 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact222 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact223 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic155 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact224 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic156 _ _ _ Shared00.fact126 Shared03.fact242 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact225 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic156 _ _ _ Shared00.fact167 Shared03.fact280 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact226 : ¬(PreconnectedSpace (sp10)) :=
  have _h549 : Nonempty (ℕ → Bool) := condition0
  have _h550 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact227 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h553 : Nonempty (ℕ → Bool) := condition0
  have _h554 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact228 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact230 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic63 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact231 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact232 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact233 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact234 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact237 : ¬(DiscreteTopology (sp10)) :=
  propLogic61 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact238 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact239 : ¬(ContractibleSpace (sp10)) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact240 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact241 : CompactSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact44 Shared00.fact122 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact242 : LocallyCompactSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact81 Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact243 : SigmaCompactSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact96 Shared00.fact168 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact244 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact245 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic62 _ _ _ Shared03.fact67 Shared00.fact146 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact246 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h593 : Nonempty (ℕ → Bool) := condition0
  have _h594 : Nonempty (ℕ → unitInterval) := condition117
  propLogic152 _ _ _ Shared03.fact82 Shared00.fact152 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact247 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact248 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic5 _ _ _ Shared03.fact69 fact213 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact250 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic121 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact251 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic131 _ _ _ _ _ Shared03.fact44 Shared00.fact122 Shared00.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact252 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic63 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact253 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact254 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact255 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact256 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic63 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact40 Shared00.fact126 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact258 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic60 _ _ _ Shared03.fact95 Shared00.fact167 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact259 : ¬(PreconnectedSpace (sp8)) :=
  have _h621 : Nonempty (ℕ → unitInterval) := condition117
  have _h622 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact260 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h625 : Nonempty (ℕ → unitInterval) := condition117
  have _h626 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact261 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic157 _ _ _ Shared00.fact417 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact262 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact263 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic155 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact264 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact265 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact266 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact267 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact269 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact270 : ¬(DiscreteTopology (sp8)) :=
  propLogic155 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact271 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact272 : ¬(ContractibleSpace (sp8)) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact273 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact274 : ¬(CompactSpace (sp8)) :=
  propLogic157 _ _ _ Shared00.fact364 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact275 : LocallyCompactSpace (sp8) :=
  propLogic156 _ _ _ Shared00.fact150 Shared00.fact414 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact276 : SigmaCompactSpace (sp8) :=
  propLogic156 _ _ _ Shared00.fact168 Shared00.fact425 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact277 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact278 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic158 _ _ _ Shared00.fact406 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact279 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h665 : Nonempty (ℕ → unitInterval) := condition117
  have _h666 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  propLogic241 _ _ _ Shared00.fact152 Shared00.fact417 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact280 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact281 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic19 _ _ _ fact213 Shared00.fact393 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact282 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic3 _ _ fact280 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact283 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic160 _ _ _ Shared00.fact161 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact284 : SecondCountableTopology (sp8) :=
  propLogic156 _ _ _ Shared00.fact165 Shared00.fact408 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact285 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic155 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h681 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h676 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact284 fact285 h681
  exact h676
private theorem fact287 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact288 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact289 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact290 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic155 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact291 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic156 _ _ _ Shared00.fact126 Shared00.fact368 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact292 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic156 _ _ _ Shared00.fact167 Shared00.fact423 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact293 : ¬(PreconnectedSpace (sp12)) :=
  have _h695 : Nonempty ℕ := condition189
  have _h696 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact294 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h699 : Nonempty ℕ := condition189
  have _h700 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact295 : LocallyConnectedSpace (sp12) :=
  propLogic60 _ _ _ Shared03.fact270 Shared00.fact152 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact296 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact297 : ¬(TopologyByExample.HasCountableDispersionSet (sp12)) :=
  propLogic63 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact298 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp12)))
private theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact300 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact301 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact302 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact303 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact304 : ¬(DiscreteTopology (sp12)) :=
  propLogic63 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact305 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact306 : ¬(ContractibleSpace (sp12)) :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact307 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact308 : ¬(CompactSpace (sp12)) :=
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact309 : LocallyCompactSpace (sp12) :=
  propLogic60 _ _ _ Shared03.fact271 Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact310 : SigmaCompactSpace (sp12) :=
  propLogic60 _ _ _ Shared03.fact281 Shared00.fact168 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact311 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic61 _ _ _ Shared03.fact275 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact312 : TopologyByExample.HasIsolatedPoint (sp12) :=
  propLogic173 _ _ _ Shared02.fact328 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact313 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h739 : Nonempty ℕ := condition189
  have _h740 : Nonempty (ℕ → unitInterval) := condition117
  propLogic209 _ _ _ _ _ Shared03.fact266 Shared00.fact175 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact314 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact315 : TopologyByExample.CountableDenseHomogeneousSpace (sp12) :=
  propLogic5 _ _ _ Shared00.fact87 fact213 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact317 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic121 _ _ _ Shared01.fact204 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact318 : SecondCountableTopology (sp12) :=
  propLogic60 _ _ _ Shared03.fact255 Shared00.fact165 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact319 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic63 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h755 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h750 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact318 fact319 h755
  exact h750
private theorem fact321 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact322 : ¬(TopologyByExample.FiniteDimensionalSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact323 : ¬(TopologyByExample.CountableDimensionalSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact324 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12)) :=
  propLogic63 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic60 _ _ _ Shared03.fact241 Shared00.fact126 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact326 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic60 _ _ _ Shared03.fact279 Shared00.fact167 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition327 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := by
  have h771 : Nonempty (ℕ → Bool) := condition0
  let : Nonempty (ℕ → Bool) := h771
  have h770 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  exact h770
private theorem fact328 : ¬(PreconnectedSpace (sp6)) :=
  have _h769 : Nonempty (ℕ → unitInterval) := condition117
  have _h772 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition327
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact329 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h775 : Nonempty (ℕ → unitInterval) := condition117
  have _h776 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition327
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact330 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic157 _ _ _ Shared02.fact301 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact331 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact332 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic155 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact333 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact334 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact335 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact336 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact338 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact339 : ¬(DiscreteTopology (sp6)) :=
  propLogic155 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact340 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact341 : ¬(ContractibleSpace (sp6)) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact342 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact343 : CompactSpace (sp6) :=
  propLogic156 _ _ _ Shared00.fact122 Shared02.fact294 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact344 : LocallyCompactSpace (sp6) :=
  propLogic156 _ _ _ Shared00.fact150 Shared02.fact299 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact345 : SigmaCompactSpace (sp6) :=
  propLogic156 _ _ _ Shared00.fact168 Shared02.fact303 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact346 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact347 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic158 _ _ _ Shared02.fact298 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact348 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h815 : Nonempty (ℕ → unitInterval) := condition117
  have _h816 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition327
  propLogic241 _ _ _ Shared00.fact152 Shared02.fact301 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact349 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact348 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact350 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic19 _ _ _ fact213 Shared02.fact297 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact351 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact352 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic160 _ _ _ Shared00.fact161 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact353 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic250 _ _ _ _ _ Shared00.fact122 Shared02.fact294 Shared00.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact354 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic155 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact355 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact356 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact357 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact358 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic155 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact359 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic156 _ _ _ Shared00.fact126 Shared02.fact295 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact360 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic156 _ _ _ Shared00.fact167 Shared02.fact302 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty Bool := by
  have h844 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h844
  have h843 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h844
    exact (inferInstance))
  exact h843
private theorem fact362 : ¬(PreconnectedSpace (sp11)) :=
  have _h845 : Nonempty Bool := condition361
  have _h846 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact363 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h849 : Nonempty Bool := condition361
  have _h850 : Nonempty (ℕ → unitInterval) := condition117
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact364 : LocallyConnectedSpace (sp11) :=
  propLogic60 _ _ _ Shared02.fact117 Shared00.fact152 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact365 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact366 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  propLogic63 _ _ _ Shared00.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact367 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp11)))
private theorem fact368 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact369 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact175 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact370 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact177 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact372 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact162 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact373 : ¬(DiscreteTopology (sp11)) :=
  propLogic63 _ _ _ Shared00.fact142 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact374 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact160 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact375 : ¬(ContractibleSpace (sp11)) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact376 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact377 : CompactSpace (sp11) :=
  propLogic60 _ _ _ Shared03.fact43 Shared00.fact122 («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact378 : LocallyCompactSpace (sp11) :=
  propLogic60 _ _ _ Shared03.fact80 Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact379 : SigmaCompactSpace (sp11) :=
  propLogic60 _ _ _ Shared02.fact129 Shared00.fact168 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact380 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic61 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact381 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic173 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact382 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h889 : Nonempty Bool := condition361
  have _h890 : Nonempty (ℕ → unitInterval) := condition117
  propLogic209 _ _ _ _ _ Shared03.fact86 Shared00.fact175 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact383 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact384 : TopologyByExample.CountableDenseHomogeneousSpace (sp11) :=
  propLogic5 _ _ _ Shared03.fact85 fact213 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact385 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact386 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic121 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact387 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) :=
  propLogic131 _ _ _ _ _ Shared03.fact43 Shared00.fact122 Shared00.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact388 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic63 _ _ _ Shared00.fact143 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact389 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact139 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact390 : ¬(TopologyByExample.FiniteDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact391 : ¬(TopologyByExample.CountableDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact392 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared00.fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact393 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic60 _ _ _ Shared03.fact39 Shared00.fact126 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact394 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic60 _ _ _ Shared03.fact94 Shared00.fact167 («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact395 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic13 _ _ _ Shared00.fact171 Shared00.fact159 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact396 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic2 _ _ Shared00.fact144 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact397 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact398 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact399 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic7 _ _ _ fact398 Shared00.fact169 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition400 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := by
  have h926 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
  exact h926
private theorem fact401 : ¬(PreconnectedSpace (sp0)) :=
  have _h925 : Nonempty (ℕ → Bool) := condition0
  have _h927 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition400
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact402 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h930 : Nonempty (ℕ → Bool) := condition0
  have _h931 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition400
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact403 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact404 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic3 _ _ fact401 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact405 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact406 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact102 Shared03.fact217 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact407 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact216 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact408 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact410 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact411 : ¬(DiscreteTopology (sp0)) :=
  propLogic42 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact412 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact88 Shared03.fact211 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact413 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic53 _ _ _ Shared03.fact76 Shared03.fact202 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact414 : ¬(ContractibleSpace (sp0)) :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact415 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact416 : ¬(CompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic192 _ _ _ _ Shared03.fact199 Shared03.fact186 Shared03.fact206 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact417 : ¬(CompactSpace (sp0)) :=
  propLogic37 _ _ _ fact416 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact418 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact210 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact419 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact215 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact420 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact421 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic43 _ _ _ Shared03.fact67 Shared03.fact207 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact422 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h972 : Nonempty (ℕ → Bool) := condition0
  have _h973 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition400
  propLogic194 _ _ _ _ _ Shared03.fact100 Shared03.fact216 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact423 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact424 : BaireSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic1 _ _ Shared03.fact187 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact425 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic125 _ _ _ _ _ Shared03.fact191 Shared03.fact193 fact424 Shared03.fact208 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact426 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic212 _ _ _ _ _ _ _ _ _ _ Shared03.fact95 Shared03.fact192 Shared03.fact81 Shared03.fact212 fact425 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact427 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact423 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact428 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact429 : SecondCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared03.fact57 Shared03.fact193 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact430 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic37 _ _ _ Shared03.fact197 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h992 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h987 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact429 fact430 h992
  exact h987
private theorem fact432 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact196 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact433 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact201 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact434 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact195 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact435 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared03.fact194 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact436 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact40 Shared03.fact187 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact437 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact95 Shared03.fact192 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty Circle := by
  have h1006 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h1006
private theorem fact439 : ¬(PreconnectedSpace (sp1)) :=
  have _h1007 : Nonempty Circle := condition438
  have _h1008 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition400
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact440 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1011 : Nonempty Circle := condition438
  have _h1012 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition400
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact441 : ¬(PreirreducibleSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic67 _ _ _ Shared03.fact213 Shared03.fact205 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact442 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic51 _ _ _ _ Shared03.fact203 Shared03.fact186 fact441 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact443 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic63 _ _ _ fact442 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact444 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact445 : T1Space (sp1) :=
  propLogic60 _ _ _ Shared01.fact43 Shared03.fact203 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact446 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact45 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact447 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic13 _ _ _ fact445 fact446 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact448 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact44 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact449 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact46 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact450 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact48 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact451 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact41 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact452 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ Shared01.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact453 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact454 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic60 _ _ _ Shared01.fact29 Shared03.fact202 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact455 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact440 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact456 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact457 : ¬(CompactSpace (sp1)) :=
  propLogic63 _ _ _ fact416 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact458 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact210 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact459 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact215 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact460 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact461 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic62 _ _ _ Shared01.fact31 Shared03.fact207 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact462 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1057 : Nonempty Circle := condition438
  have _h1058 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition400
  propLogic226 _ _ _ Shared01.fact34 fact442 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact463 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact464 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic251 _ _ _ _ _ _ _ _ _ _ Shared01.fact17 Shared03.fact192 Shared01.fact33 Shared03.fact212 fact425 («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact465 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact463 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact466 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic121 _ _ _ Shared01.fact40 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact467 : SecondCountableTopology (sp1) :=
  propLogic60 _ _ _ Shared01.fact18 Shared03.fact193 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact468 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ Shared01.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1073 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1068 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact467 fact468 h1073
  exact h1068
private theorem fact470 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact196 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact471 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact201 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact472 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact195 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact473 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact194 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact474 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact9 Shared03.fact187 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact475 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact17 Shared03.fact192 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact21, fact22, fact23, fact24, fact25, fact16, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact20, fact35, fact36, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_true fact16) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact20) (dec_false fact35) (dec_false fact36) (dec_false fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact38, fact39⟩, realises16⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact40, fact41, fact42, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact44, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact44) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact72, fact73⟩, realises18⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨Shared01.fact84, fact75, Shared01.fact104, fact76, fact77, Shared01.fact114, Shared01.fact108, Shared01.fact115, Shared01.fact116, Shared01.fact111, Shared01.fact93, Shared01.fact109, Shared01.fact95, fact74, Shared01.fact83, Shared01.fact78, Shared01.fact103, Shared01.fact113, Shared01.fact107, Shared01.fact98, Shared01.fact99, fact78, Shared01.fact85, fact79, Shared01.fact110, Shared01.fact100, Shared01.fact94, Shared01.fact92, Shared01.fact91, Shared01.fact88, Shared01.fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true Shared01.fact84) (dec_true fact75) (dec_true Shared01.fact104) (dec_false fact76) (dec_false fact77) (dec_false Shared01.fact114) (dec_false Shared01.fact108) (dec_false Shared01.fact115) (dec_false Shared01.fact116) (dec_false Shared01.fact111) (dec_false Shared01.fact93) (dec_false Shared01.fact109) (dec_false Shared01.fact95) (dec_true fact74) (dec_true Shared01.fact83) (dec_true Shared01.fact78) (dec_true Shared01.fact103) (dec_true Shared01.fact113) (dec_false Shared01.fact107) (dec_false Shared01.fact98) (dec_false Shared01.fact99) (dec_false fact78) (dec_false Shared01.fact85) (dec_false fact79) (dec_false Shared01.fact110) (dec_false Shared01.fact100) (dec_false Shared01.fact94) (dec_false Shared01.fact92) (dec_false Shared01.fact91) (dec_false Shared01.fact88) (dec_false Shared01.fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨Shared01.fact79, Shared01.fact112⟩, realises20⟩
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact81, fact82, fact83, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact114, fact115⟩, realises21⟩
-- 0000000000000000010100000000000: sum(metric-fan, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) := ⟨fact118, fact119, fact120, fact121, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact122, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact145, fact144, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) = (fun i ↦ (655360 : Nat).testBit i.val) :=
  Core.mk_realises 655360 (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact122) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact145) (dec_false fact144) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact150, fact151⟩, realises29⟩
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact156, fact157, fact158, fact160, fact162, fact159, fact163, fact164, fact165, fact166, fact154, fact167, fact161, fact170, fact171, fact172, fact173, fact174, fact175, fact153, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact159) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact154) (dec_false fact167) (dec_false fact161) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_true fact153) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact187, fact188⟩, realises33⟩
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨fact191, fact192, fact193, fact194, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact195, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact214, fact215, fact216, fact219, fact218, fact220, fact221, fact222, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact195) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact219) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact224, fact225⟩, realises37⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact226, fact227, fact228, fact229, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact230, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact230) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact257, fact258⟩, realises38⟩
-- 0000000000000000110100100000000: sum(hilbert-cube, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) := ⟨fact259, fact260, fact261, fact262, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact263, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact286, fact285, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  Core.mk_realises 4915200 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact263) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact286) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact291, fact292⟩, realises42⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact293, fact294, fact295, fact296, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact297, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact320, fact319, fact321, fact322, fact323, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact297) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact320) (dec_false fact319) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact325, fact326⟩, realises43⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨fact328, fact329, fact330, fact331, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact332, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact332) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_true fact345) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨fact359, fact360⟩, realises44⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact362, fact363, fact364, fact365, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact366, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact366) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact393, fact394⟩, realises45⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨Shared00.fact129, Shared00.fact158, Shared00.fact152, fact395, fact396, Shared00.fact159, Shared00.fact175, Shared00.fact177, Shared00.fact181, Shared00.fact162, Shared00.fact142, Shared00.fact160, Shared00.fact144, Shared00.fact130, fact397, Shared00.fact122, Shared00.fact150, Shared00.fact168, Shared00.fact155, Shared00.fact146, Shared00.fact145, Shared00.fact120, fact213, fact399, Shared00.fact161, Shared00.fact147, Shared00.fact143, Shared00.fact139, Shared00.fact138, Shared00.fact137, Shared00.fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true Shared00.fact129) (dec_true Shared00.fact158) (dec_true Shared00.fact152) (dec_false fact395) (dec_false fact396) (dec_false Shared00.fact159) (dec_false Shared00.fact175) (dec_false Shared00.fact177) (dec_false Shared00.fact181) (dec_false Shared00.fact162) (dec_false Shared00.fact142) (dec_false Shared00.fact160) (dec_false Shared00.fact144) (dec_true Shared00.fact130) (dec_true fact397) (dec_true Shared00.fact122) (dec_true Shared00.fact150) (dec_true Shared00.fact168) (dec_false Shared00.fact155) (dec_false Shared00.fact146) (dec_true Shared00.fact145) (dec_true Shared00.fact120) (dec_true fact213) (dec_false fact399) (dec_false Shared00.fact161) (dec_false Shared00.fact147) (dec_false Shared00.fact143) (dec_false Shared00.fact139) (dec_false Shared00.fact138) (dec_false Shared00.fact137) (dec_false Shared00.fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨Shared00.fact126, Shared00.fact167⟩, realises46⟩
-- 0000010000011000000000000000000: sum(cantor-set, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact426, fact427, fact428, fact431, fact430, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (6176 : Nat).testBit i.val) :=
  Core.mk_realises 6176 (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact431) (dec_false fact430) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6176 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact436, fact437⟩, realises231⟩
-- 0000000000001000000000000000000: sum(circle, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact439, fact440, fact443, fact444, fact447, fact446, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact469, fact468, fact470, fact471, fact472, fact473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact439) (dec_false fact440) (dec_false fact443) (dec_false fact444) (dec_false fact447) (dec_false fact446) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact469) (dec_false fact468) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact474, fact475⟩, realises232⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
