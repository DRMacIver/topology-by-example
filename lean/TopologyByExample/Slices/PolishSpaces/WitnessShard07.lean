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
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.EarringArcs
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
private noncomputable abbrev sp2 := (TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp3 := (ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp4 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))
private noncomputable abbrev sp5 := (Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp6 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp7 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))
private noncomputable abbrev sp8 := (OnePoint (ℕ)) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp10 := (Bool) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp11 := (ℕ) ⊕ (ℕ → unitInterval)
private theorem fact0 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic218 _ _ _ _ Shared00.fact158 Shared00.fact191 Shared00.fact174 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic3 _ _ Shared00.fact174 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic4 _ _ Shared00.fact178 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty (ℕ → ℕ) := by
  have h12 : Nonempty (ℕ → ℕ) := inferInstance
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h14 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h14
private theorem fact8 : ¬(PreconnectedSpace (sp3)) :=
  have _h13 : Nonempty (ℕ → ℕ) := condition6
  have _h15 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic36 _ _ _ Shared03.fact51 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact9 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h18 : Nonempty (ℕ → ℕ) := condition6
  have _h19 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic36 _ _ _ Shared03.fact84 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact10 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h22 : Nonempty (ℕ → ℕ) := condition6
  have _h23 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic36 _ _ _ Shared03.fact83 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact11 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic3 _ _ Shared03.fact42 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic136 _ _ _ fact11 Shared00.fact176 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact13 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h32 : Nonempty (ℕ → ℕ) := condition6
  have _h33 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic27 _ _ _ Shared00.fact193 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h36 : Nonempty (ℕ → ℕ) := condition6
  have _h37 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic27 _ _ _ Shared00.fact187 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact16 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h40 : Nonempty (ℕ → ℕ) := condition6
  have _h41 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic27 _ _ _ Shared00.fact194 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h44 : Nonempty (ℕ → ℕ) := condition6
  have _h45 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic27 _ _ _ Shared00.fact195 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact18 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h48 : Nonempty (ℕ → ℕ) := condition6
  have _h49 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic36 _ _ _ Shared03.fact88 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact19 : ¬(DiscreteTopology (sp3)) :=
  have _h52 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic34 _ _ Shared03.fact65 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h55 : Nonempty (ℕ → ℕ) := condition6
  have _h56 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact188 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact21 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h59 : Nonempty (ℕ → ℕ) := condition6
  have _h60 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact174 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact22 : ¬(ContractibleSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact54 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic31 _ _ _ Shared03.fact72 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact24 : ¬(CompactSpace (sp3)) :=
  have _h67 : Nonempty (ℕ → ℕ) := condition6
  have _h68 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic36 _ _ _ Shared03.fact41 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact25 : ¬(LocallyCompactSpace (sp3)) :=
  have _h71 : Nonempty (ℕ → ℕ) := condition6
  have _h72 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic31 _ _ _ Shared03.fact82 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact26 : ¬(SigmaCompactSpace (sp3)) :=
  have _h75 : Nonempty (ℕ → ℕ) := condition6
  have _h76 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic36 _ _ _ Shared03.fact92 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact27 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic199 _ _ _ Shared03.fact79 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic36 _ _ _ Shared03.fact80 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact29 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h83 : Nonempty (ℕ → ℕ) := condition6
  have _h84 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact77 Shared00.fact163 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact30 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h89 : Nonempty (ℕ → ℕ) := condition6
  have _h90 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact77 Shared03.fact91 Shared00.fact163 Shared00.fact165 Shared00.fact178 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h95 : Nonempty (ℕ → ℕ) := condition6
  have _h96 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic31 _ _ _ Shared03.fact87 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact34 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h99 : Nonempty (ℕ → ℕ) := condition6
  have _h100 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic195 _ _ _ _ _ Shared00.fact157 Shared00.fact179 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h103 : Nonempty (ℕ → ℕ) := condition6
  have _h104 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact173 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h107 : Nonempty (ℕ → ℕ) := condition6
  have _h108 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact171 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact37 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h111 : Nonempty (ℕ → ℕ) := condition6
  have _h112 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact170 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact38 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h115 : Nonempty (ℕ → ℕ) := condition6
  have _h116 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact167 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact39 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h119 : Nonempty (ℕ → ℕ) := condition6
  have _h120 : Nonempty TopologyByExample.HilbertCubeWithTail := condition7
  propLogic35 _ _ _ Shared00.fact166 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact44 Shared00.fact158 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact41 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact91 Shared00.fact191 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty TopologyByExample.MetricFan := by
  have h127 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty (ℕ → unitInterval) := by
  have h129 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h129
private theorem fact44 : ¬(PreconnectedSpace (sp2)) :=
  have _h128 : Nonempty TopologyByExample.MetricFan := condition42
  have _h130 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact45 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h133 : Nonempty TopologyByExample.MetricFan := condition42
  have _h134 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact46 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact78 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact47 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact48 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic47 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact49 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact50 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact51 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact52 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact54 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact55 : ¬(DiscreteTopology (sp2)) :=
  propLogic47 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact56 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact57 : ¬(ContractibleSpace (sp2)) :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact58 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact59 : ¬(CompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact53 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact60 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact61 : SigmaCompactSpace (sp2) :=
  propLogic50 _ _ _ Shared02.fact84 Shared01.fact133 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact62 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact120 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact63 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic170 _ _ _ Shared02.fact75 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h173 : Nonempty TopologyByExample.MetricFan := condition42
  have _h174 : Nonempty (ℕ → unitInterval) := condition43
  propLogic149 _ _ _ Shared02.fact78 Shared01.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic205 _ _ _ _ _ _ _ Shared02.fact68 Shared01.fact130 Shared02.fact54 Shared02.fact66 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic119 _ _ _ Shared01.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact69 : SecondCountableTopology (sp2) :=
  propLogic50 _ _ _ Shared02.fact68 Shared01.fact130 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic47 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h189 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h184 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact69 fact70 h189
  exact h184
private theorem fact72 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact73 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact74 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact75 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic50 _ _ _ Shared02.fact56 Shared01.fact91 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact77 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic50 _ _ _ Shared02.fact83 Shared01.fact132 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact78 : T1Space (ℕ → unitInterval) :=
  propLogic28 _ _ Shared02.fact411 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact79 : T1Space (sp8) :=
  propLogic50 _ _ _ Shared01.fact174 fact78 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact80 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic170 _ _ _ Shared01.fact182 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact81 : ¬(DiscreteTopology (sp8)) :=
  propLogic47 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact82 : ¬(Subsingleton (sp8)) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp8)))
private theorem fact83 : ¬(PreconnectedSpace (sp8)) :=
  propLogic238 _ _ _ _ fact79 fact80 fact82 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp8)))
private theorem fact84 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact85 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact187 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact86 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact87 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic0 _ _ _ fact79 fact86 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact88 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic47 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact90 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact91 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact94 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact95 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact176 («conditional_rule.sum-finitely-generated-homology» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact96 : ¬(TopologyByExample.AcyclicSpace (sp8)) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.acyclic-implies-finitely-generated-homology» (X := (sp8)))
private theorem fact97 : ¬(ContractibleSpace (sp8)) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (sp8)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact99 : CompactSpace (sp8) :=
  propLogic50 _ _ _ Shared01.fact146 Shared01.fact87 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact100 : LocallyCompactSpace (sp8) :=
  propLogic50 _ _ _ Shared01.fact185 Shared01.fact115 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact101 : SigmaCompactSpace (sp8) :=
  propLogic50 _ _ _ Shared01.fact196 Shared01.fact133 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact120 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact182 Shared01.fact107 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic205 _ _ _ _ _ _ _ Shared01.fact193 Shared01.fact130 Shared01.fact180 Shared01.fact169 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic119 _ _ _ Shared01.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact108 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared01.fact146 Shared01.fact87 Shared01.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic47 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact110 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact111 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact112 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact113 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic47 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic50 _ _ _ Shared01.fact152 Shared01.fact91 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic50 _ _ _ Shared01.fact195 Shared01.fact132 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty (ℕ → Bool) := by
  have h281 : Nonempty (ℕ → Bool) := inferInstance
  exact h281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty ℕ := by
  have h284 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h284
  have h283 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h284
    exact (inferInstance))
  exact h283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h282 : Nonempty (ℕ → Bool) := condition116
  let : Nonempty (ℕ → Bool) := h282
  have h285 : Nonempty ℕ := condition117
  let : Nonempty ℕ := h285
  have h280 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h280
private theorem fact119 : ¬(PreconnectedSpace (sp6)) :=
  have _h279 : Nonempty (ℕ → unitInterval) := condition43
  have _h286 : Nonempty ((ℕ → Bool) × (ℕ)) := condition118
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact120 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h289 : Nonempty (ℕ → unitInterval) := condition43
  have _h290 : Nonempty ((ℕ → Bool) × (ℕ)) := condition118
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact121 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic154 _ _ _ Shared01.fact323 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact122 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact123 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic152 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact124 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact125 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact126 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact127 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact128 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact129 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact130 : ¬(DiscreteTopology (sp6)) :=
  propLogic152 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact131 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact132 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact133 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact134 : ¬(CompactSpace (sp6)) :=
  propLogic154 _ _ _ Shared01.fact267 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact135 : LocallyCompactSpace (sp6) :=
  propLogic153 _ _ _ Shared01.fact115 Shared01.fact320 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact136 : SigmaCompactSpace (sp6) :=
  propLogic153 _ _ _ Shared01.fact133 Shared01.fact337 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact137 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact120 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic201 _ _ _ Shared01.fact111 Shared01.fact315 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact139 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h329 : Nonempty (ℕ → unitInterval) := condition43
  have _h330 : Nonempty ((ℕ → Bool) × (ℕ)) := condition118
  propLogic240 _ _ _ Shared01.fact117 Shared01.fact323 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact140 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact141 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
private theorem fact142 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic5 _ _ _ fact141 Shared01.fact278 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact144 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic157 _ _ _ Shared01.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact145 : SecondCountableTopology (sp6) :=
  propLogic153 _ _ _ Shared01.fact130 Shared01.fact298 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact146 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic152 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h345 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h340 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact145 fact146 h345
  exact h340
private theorem fact148 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact149 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact150 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact151 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic152 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic153 _ _ _ Shared01.fact91 Shared01.fact272 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact153 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic153 _ _ _ Shared01.fact132 Shared01.fact334 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact154 : ¬(PreconnectedSpace (sp9)) :=
  have _h359 : Nonempty (ℕ → Bool) := condition116
  have _h360 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact155 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h363 : Nonempty (ℕ → Bool) := condition116
  have _h364 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact156 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact157 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact158 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic47 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact159 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact160 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact161 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact162 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact164 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact165 : ¬(DiscreteTopology (sp9)) :=
  propLogic53 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact166 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact167 : ¬(ContractibleSpace (sp9)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact168 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact169 : CompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact104 Shared01.fact87 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact170 : LocallyCompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact132 Shared01.fact115 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact171 : SigmaCompactSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact154 Shared01.fact133 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact172 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact173 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic66 _ _ _ Shared03.fact127 Shared01.fact111 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact174 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h403 : Nonempty (ℕ → Bool) := condition116
  have _h404 : Nonempty (ℕ → unitInterval) := condition43
  propLogic149 _ _ _ Shared03.fact133 Shared01.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact175 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact176 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic12 _ _ _ Shared03.fact114 fact141 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact177 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact178 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic118 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact179 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared03.fact104 Shared01.fact87 Shared01.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact180 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic47 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact181 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact182 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact183 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact184 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact185 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact100 Shared01.fact91 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact186 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic50 _ _ _ Shared03.fact153 Shared01.fact132 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h433 : Nonempty (ℕ → Bool) := condition116
  let : Nonempty (ℕ → Bool) := h433
  have h432 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h432
private theorem fact188 : ¬(PreconnectedSpace (sp7)) :=
  have _h431 : Nonempty (ℕ → unitInterval) := condition43
  have _h434 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition187
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact189 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h437 : Nonempty (ℕ → unitInterval) := condition43
  have _h438 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition187
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact190 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic154 _ _ _ Shared03.fact391 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic152 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact193 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact192 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact194 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact195 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact196 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact199 : ¬(DiscreteTopology (sp7)) :=
  propLogic152 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact200 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact201 : ¬(ContractibleSpace (sp7)) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact202 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact203 : ¬(CompactSpace (sp7)) :=
  propLogic154 _ _ _ Shared03.fact362 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact204 : LocallyCompactSpace (sp7) :=
  propLogic153 _ _ _ Shared01.fact115 Shared03.fact390 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact205 : SigmaCompactSpace (sp7) :=
  propLogic153 _ _ _ Shared01.fact133 Shared03.fact395 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact120 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact207 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic155 _ _ _ Shared03.fact383 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h477 : Nonempty (ℕ → unitInterval) := condition43
  have _h478 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition187
  propLogic240 _ _ _ Shared01.fact117 Shared03.fact391 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact209 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact210 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic5 _ _ _ fact141 Shared03.fact369 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic157 _ _ _ Shared01.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact213 : SecondCountableTopology (sp7) :=
  propLogic153 _ _ _ Shared01.fact130 Shared03.fact385 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic152 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h493 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h488 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact213 fact214 h493
  exact h488
private theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact217 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact218 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact219 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic152 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic153 _ _ _ Shared01.fact91 Shared03.fact363 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic153 _ _ _ Shared01.fact132 Shared03.fact393 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact222 : ¬(PreconnectedSpace (sp11)) :=
  have _h507 : Nonempty ℕ := condition117
  have _h508 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact223 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h511 : Nonempty ℕ := condition117
  have _h512 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact224 : LocallyConnectedSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact388 Shared01.fact117 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact225 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact226 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  propLogic47 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact227 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp11)))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact229 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact230 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact233 : ¬(DiscreteTopology (sp11)) :=
  propLogic47 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact235 : ¬(ContractibleSpace (sp11)) :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact236 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact237 : ¬(CompactSpace (sp11)) :=
  propLogic53 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact238 : LocallyCompactSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact389 Shared01.fact115 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact239 : SigmaCompactSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact394 Shared01.fact133 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact240 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic53 _ _ _ Shared01.fact326 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact241 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic170 _ _ _ Shared03.fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact242 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h551 : Nonempty ℕ := condition117
  have _h552 : Nonempty (ℕ → unitInterval) := condition43
  propLogic204 _ _ _ _ _ Shared03.fact76 Shared01.fact137 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact244 : TopologyByExample.CountableDenseHomogeneousSpace (sp11) :=
  propLogic12 _ _ _ Shared03.fact368 fact141 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact245 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact246 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic118 _ _ _ Shared01.fact191 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact247 : SecondCountableTopology (sp11) :=
  propLogic50 _ _ _ Shared03.fact61 Shared01.fact130 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact248 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic47 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h567 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h562 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact247 fact248 h567
  exact h562
private theorem fact250 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact251 : ¬(TopologyByExample.FiniteDimensionalSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact252 : ¬(TopologyByExample.CountableDimensionalSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact253 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11)) :=
  propLogic47 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact254 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact43 Shared01.fact91 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact255 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact90 Shared01.fact132 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition256 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := by
  have h583 : Nonempty (ℕ → Bool) := condition116
  let : Nonempty (ℕ → Bool) := h583
  have h582 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  exact h582
private theorem fact257 : ¬(PreconnectedSpace (sp4)) :=
  have _h581 : Nonempty (ℕ → unitInterval) := condition43
  have _h584 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition256
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact258 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h587 : Nonempty (ℕ → unitInterval) := condition43
  have _h588 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition256
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact259 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic154 _ _ _ Shared03.fact408 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact260 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact261 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic152 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact262 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact264 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact265 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact267 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact268 : ¬(DiscreteTopology (sp4)) :=
  propLogic152 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact269 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact270 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact271 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact272 : CompactSpace (sp4) :=
  propLogic153 _ _ _ Shared01.fact87 Shared03.fact401 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact273 : LocallyCompactSpace (sp4) :=
  propLogic153 _ _ _ Shared01.fact115 Shared03.fact407 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact274 : SigmaCompactSpace (sp4) :=
  propLogic153 _ _ _ Shared01.fact133 Shared03.fact411 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact120 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact276 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic155 _ _ _ Shared03.fact406 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact277 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h627 : Nonempty (ℕ → unitInterval) := condition43
  have _h628 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition256
  propLogic240 _ _ _ Shared01.fact117 Shared03.fact408 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact278 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact279 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic5 _ _ _ fact141 Shared03.fact403 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact280 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic157 _ _ _ Shared01.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact282 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic241 _ _ _ _ _ Shared01.fact87 Shared03.fact401 Shared01.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact283 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic152 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact284 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact285 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact286 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact287 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic152 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic153 _ _ _ Shared01.fact91 Shared03.fact402 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact289 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic153 _ _ _ Shared01.fact132 Shared03.fact409 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition290 : Nonempty Bool := by
  have h656 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h656
  have h655 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h656
    exact (inferInstance))
  exact h655
private theorem fact291 : ¬(PreconnectedSpace (sp10)) :=
  have _h657 : Nonempty Bool := condition290
  have _h658 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact292 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h661 : Nonempty Bool := condition290
  have _h662 : Nonempty (ℕ → unitInterval) := condition43
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact293 : LocallyConnectedSpace (sp10) :=
  propLogic50 _ _ _ Shared02.fact27 Shared01.fact117 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact294 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact295 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic47 _ _ _ Shared01.fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact297 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact298 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact137 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact299 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact300 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact145 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact301 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact302 : ¬(DiscreteTopology (sp10)) :=
  propLogic47 _ _ _ Shared01.fact107 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact303 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact125 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact304 : ¬(ContractibleSpace (sp10)) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact305 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact306 : CompactSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact103 Shared01.fact87 («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact307 : LocallyCompactSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact131 Shared01.fact115 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact308 : SigmaCompactSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact410 Shared01.fact133 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact309 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact310 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic170 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact311 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h701 : Nonempty Bool := condition290
  have _h702 : Nonempty (ℕ → unitInterval) := condition43
  propLogic204 _ _ _ _ _ Shared03.fact140 Shared01.fact137 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact312 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact313 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic12 _ _ _ Shared03.fact139 fact141 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact314 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact315 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic118 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact316 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared03.fact103 Shared01.fact87 Shared01.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact317 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic47 _ _ _ Shared01.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact318 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact104 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact319 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact320 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact102 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact321 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact99 Shared01.fact91 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact323 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact152 Shared01.fact132 («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact324 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic0 _ _ _ fact78 Shared01.fact138 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact325 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic3 _ _ Shared01.fact109 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact326 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact327 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic14 _ _ _ fact327 Shared01.fact134 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact329 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact330 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact331 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact332 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact331 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact333 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact334 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact335 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic94 _ _ _ fact331 fact335 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact337 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic3 _ _ fact336 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ _ fact332 fact335 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact339 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic18 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact340 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic3 _ _ fact339 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact341 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact342 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact343 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact344 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic70 _ _ _ _ _ fact341 fact343 fact342 fact334 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic43 _ _ _ fact331 fact335 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact346 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact347 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact348 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact349 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact350 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact351 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact352 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic12 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact353 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty TopologyByExample.HawaiianEarring := by
  have h771 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  exact h771
private theorem fact355 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  have _h772 : Nonempty TopologyByExample.HawaiianEarring := condition354
  propLogic9 _ _ fact351 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact356 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact357 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h778 : Nonempty TopologyByExample.HawaiianEarring := condition354
  propLogic3 _ _ fact348 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact358 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic15 _ _ _ _ fact330 fact356 fact357 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact359 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact360 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact361 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact362 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact363 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic10 _ _ _ fact361 fact362 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact364 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.HawaiianEarring) :=
  propLogic16 _ _ _ fact330 fact359 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact365 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic96 _ _ _ fact363 fact364 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact366 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact367 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact368 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact369 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic77 _ _ _ _ _ fact353 fact350 fact356 fact347 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact370 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact371 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic68 _ _ _ _ fact370 fact363 fact350 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact372 : NormalSpace TopologyByExample.HawaiianEarring :=
  propLogic10 _ _ _ fact341 fact343 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact373 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic11 _ _ _ fact372 fact370 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic12 _ _ _ fact342 fact351 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact375 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition376 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h810 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h810
private theorem fact377 : ¬(PreconnectedSpace (sp5)) :=
  have _h811 : Nonempty (Set.Ico (0 : ℝ) 1) := condition376
  have _h812 : Nonempty ((ℕ → Bool) × (ℕ)) := condition118
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h815 : Nonempty (Set.Ico (0 : ℝ) 1) := condition376
  have _h816 : Nonempty ((ℕ → Bool) × (ℕ)) := condition118
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact379 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic27 _ _ _ Shared01.fact323 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact381 : T1Space (sp5) :=
  propLogic44 _ _ _ Shared00.fact104 Shared01.fact303 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact382 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact112 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact383 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact381 fact382 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact384 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact119 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact385 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact120 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact122 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact387 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact115 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact388 : ¬(DiscreteTopology (sp5)) :=
  propLogic36 _ _ _ Shared00.fact100 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact389 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact113 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact390 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic44 _ _ _ Shared00.fact102 Shared01.fact309 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact391 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact392 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact393 : ¬(CompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact83 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact394 : LocallyCompactSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact109 Shared01.fact320 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact395 : SigmaCompactSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact118 Shared01.fact337 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact396 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared00.fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact397 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic39 _ _ _ Shared00.fact105 Shared01.fact315 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact398 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h857 : Nonempty (Set.Ico (0 : ℝ) 1) := condition376
  have _h858 : Nonempty ((ℕ → Bool) × (ℕ)) := condition118
  propLogic240 _ _ _ Shared00.fact110 Shared01.fact323 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact399 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact398 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact400 : SecondCountableTopology (sp5) :=
  propLogic44 _ _ _ Shared00.fact116 Shared01.fact298 («conditional_rule.sum-second-countable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact401 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic16 _ _ _ Shared00.fact91 Shared00.fact106 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact402 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic36 _ _ _ fact401 («conditional_rule.sum-open-orbits» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact403 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic96 _ _ _ fact400 fact402 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact404 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact405 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic31 _ _ _ Shared00.fact114 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h875 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h874 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic234 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) Shared00.fact88 Shared01.fact316 Shared00.fact83 Shared01.fact267 h875
    exact h874
private theorem fact407 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic44 _ _ _ Shared00.fact92 Shared01.fact304 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact408 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact95 Shared01.fact290 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact409 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact101 Shared01.fact305 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact410 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact93 Shared01.fact281 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact411 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact121 Shared01.fact348 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact412 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact87 Shared01.fact272 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact413 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic44 _ _ _ Shared00.fact117 Shared01.fact334 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition414 : Nonempty Circle := by
  have h891 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h891
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition415 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := by
  have h893 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
  exact h893
private theorem fact416 : ¬(PreconnectedSpace (sp1)) :=
  have _h892 : Nonempty Circle := condition414
  have _h894 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition415
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact417 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h897 : Nonempty Circle := condition414
  have _h898 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition415
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact418 : ¬(PreirreducibleSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic94 _ _ _ Shared00.fact151 Shared00.fact143 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact419 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic102 _ _ _ _ Shared00.fact141 Shared00.fact124 fact418 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact420 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact419 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact421 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact422 : T1Space (sp1) :=
  propLogic50 _ _ _ Shared02.fact383 Shared00.fact141 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact423 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact43 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact424 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic0 _ _ _ fact422 fact423 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact425 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact42 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact426 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact44 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact46 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact428 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact429 : ¬(DiscreteTopology (sp1)) :=
  propLogic53 _ _ _ Shared02.fact369 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact430 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact431 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic50 _ _ _ Shared02.fact362 Shared00.fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact432 : ¬(ContractibleSpace (sp1)) :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact433 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact434 : ¬(CompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic187 _ _ _ _ Shared00.fact137 Shared00.fact124 Shared00.fact144 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact435 : ¬(CompactSpace (sp1)) :=
  propLogic47 _ _ _ fact434 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact436 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact148 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact437 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact153 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact35 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact439 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic66 _ _ _ Shared02.fact370 Shared00.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact440 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h945 : Nonempty Circle := condition414
  have _h946 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition415
  propLogic222 _ _ _ Shared01.fact32 fact419 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact441 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact440 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact442 : BaireSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2 _ _ Shared00.fact125 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact443 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic121 _ _ _ _ _ Shared00.fact129 Shared00.fact131 fact442 Shared00.fact146 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact444 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic242 _ _ _ _ _ _ _ _ _ _ Shared02.fact349 Shared00.fact130 Shared02.fact372 Shared00.fact150 fact443 («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact445 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact446 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic118 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact447 : SecondCountableTopology (sp1) :=
  propLogic50 _ _ _ Shared02.fact350 Shared00.fact131 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact448 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic53 _ _ _ Shared02.fact358 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h965 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h960 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact447 fact448 h965
  exact h960
private theorem fact450 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact134 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact451 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact139 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact452 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact133 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact453 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact132 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic50 _ _ _ Shared02.fact340 Shared00.fact125 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic50 _ _ _ Shared02.fact349 Shared00.fact130 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact456 : ¬(PreconnectedSpace (sp0)) :=
  have _h979 : Nonempty (ℕ → Bool) := condition116
  have _h980 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition415
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact457 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h983 : Nonempty (ℕ → Bool) := condition116
  have _h984 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition415
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact458 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic4 _ _ fact456 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact460 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact461 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact164 Shared00.fact155 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact462 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact154 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact463 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact156 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact152 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact465 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact466 : ¬(DiscreteTopology (sp0)) :=
  propLogic36 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact467 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact142 Shared00.fact149 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact468 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic44 _ _ _ Shared03.fact123 Shared00.fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact469 : ¬(ContractibleSpace (sp0)) :=
  propLogic4 _ _ fact457 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact470 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact471 : ¬(CompactSpace (sp0)) :=
  propLogic27 _ _ _ fact434 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact472 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact148 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact473 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact153 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact474 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact475 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic39 _ _ _ Shared03.fact127 Shared00.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact476 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1023 : Nonempty (ℕ → Bool) := condition116
  have _h1024 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition415
  propLogic189 _ _ _ _ _ Shared03.fact162 Shared00.fact154 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact477 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact476 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact478 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic207 _ _ _ _ _ _ _ _ _ _ Shared03.fact153 Shared00.fact130 Shared03.fact132 Shared00.fact150 fact443 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact479 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact480 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact481 : SecondCountableTopology (sp0) :=
  propLogic44 _ _ _ Shared03.fact149 Shared00.fact131 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact482 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic27 _ _ _ Shared00.fact135 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1039 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1034 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact481 fact482 h1039
  exact h1034
private theorem fact484 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact134 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact485 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact139 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact486 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact133 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact487 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact132 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact488 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact100 Shared00.fact125 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact489 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact153 Shared00.fact130 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨Shared00.fact163, fact1, Shared00.fact183, fact2, fact3, Shared00.fact193, Shared00.fact187, Shared00.fact194, Shared00.fact195, Shared00.fact190, Shared00.fact172, Shared00.fact188, Shared00.fact174, fact0, Shared00.fact162, Shared00.fact157, Shared00.fact182, Shared00.fact192, Shared00.fact186, Shared00.fact177, Shared00.fact178, fact4, Shared00.fact164, fact5, Shared00.fact189, Shared00.fact179, Shared00.fact173, Shared00.fact171, Shared00.fact170, Shared00.fact167, Shared00.fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true Shared00.fact163) (dec_true fact1) (dec_true Shared00.fact183) (dec_false fact2) (dec_false fact3) (dec_false Shared00.fact193) (dec_false Shared00.fact187) (dec_false Shared00.fact194) (dec_false Shared00.fact195) (dec_false Shared00.fact190) (dec_false Shared00.fact172) (dec_false Shared00.fact188) (dec_false Shared00.fact174) (dec_true fact0) (dec_true Shared00.fact162) (dec_true Shared00.fact157) (dec_true Shared00.fact182) (dec_true Shared00.fact192) (dec_false Shared00.fact186) (dec_false Shared00.fact177) (dec_false Shared00.fact178) (dec_false fact4) (dec_false Shared00.fact164) (dec_false fact5) (dec_false Shared00.fact189) (dec_false Shared00.fact179) (dec_false Shared00.fact173) (dec_false Shared00.fact171) (dec_false Shared00.fact170) (dec_false Shared00.fact167) (dec_false Shared00.fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨Shared00.fact158, Shared00.fact191⟩, realises20⟩
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact8, fact9, fact10, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact40, fact41⟩, realises21⟩
-- 0000000000000000010100000000000: sum(metric-fan, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) := ⟨fact44, fact45, fact46, fact47, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact48, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact71, fact70, fact72, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) = (fun i ↦ (655360 : Nat).testBit i.val) :=
  Core.mk_realises 655360 (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact48) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact71) (dec_false fact70) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact76, fact77⟩, realises29⟩
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact83, fact84, fact85, fact87, fact89, fact86, fact90, fact91, fact92, fact93, fact81, fact94, fact88, fact97, fact98, fact99, fact100, fact101, fact102, fact80, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact86) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact81) (dec_false fact94) (dec_false fact88) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_true fact80) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact114, fact115⟩, realises33⟩
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨fact119, fact120, fact121, fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact123, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact142, fact143, fact144, fact147, fact146, fact148, fact149, fact150, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact123) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact147) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact152, fact153⟩, realises37⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact154, fact155, fact156, fact157, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact158, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact158) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact185, fact186⟩, realises38⟩
-- 0000000000000000110100100000000: sum(hilbert-cube, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) := ⟨fact188, fact189, fact190, fact191, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact192, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact215, fact214, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  Core.mk_realises 4915200 (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact192) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact220, fact221⟩, realises42⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact222, fact223, fact224, fact225, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact226, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact249, fact248, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact226) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact249) (dec_false fact248) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact254, fact255⟩, realises43⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨fact257, fact258, fact259, fact260, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact261, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact261) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨fact288, fact289⟩, realises44⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact291, fact292, fact293, fact294, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact295, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact295) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact322, fact323⟩, realises45⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨Shared01.fact94, Shared01.fact123, Shared01.fact117, fact324, fact325, Shared01.fact138, Shared01.fact137, Shared01.fact140, Shared01.fact145, Shared01.fact127, Shared01.fact107, Shared01.fact125, Shared01.fact109, Shared01.fact95, fact326, Shared01.fact87, Shared01.fact115, Shared01.fact133, Shared01.fact120, Shared01.fact111, Shared01.fact110, Shared01.fact85, fact141, fact328, Shared01.fact126, Shared01.fact112, Shared01.fact108, Shared01.fact104, Shared01.fact103, Shared01.fact102, Shared01.fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true Shared01.fact94) (dec_true Shared01.fact123) (dec_true Shared01.fact117) (dec_false fact324) (dec_false fact325) (dec_false Shared01.fact138) (dec_false Shared01.fact137) (dec_false Shared01.fact140) (dec_false Shared01.fact145) (dec_false Shared01.fact127) (dec_false Shared01.fact107) (dec_false Shared01.fact125) (dec_false Shared01.fact109) (dec_true Shared01.fact95) (dec_true fact326) (dec_true Shared01.fact87) (dec_true Shared01.fact115) (dec_true Shared01.fact133) (dec_false Shared01.fact120) (dec_false Shared01.fact111) (dec_true Shared01.fact110) (dec_true Shared01.fact85) (dec_true fact141) (dec_false fact328) (dec_false Shared01.fact126) (dec_false Shared01.fact112) (dec_false Shared01.fact108) (dec_false Shared01.fact104) (dec_false Shared01.fact103) (dec_false Shared01.fact102) (dec_false Shared01.fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨Shared01.fact91, Shared01.fact132⟩, realises46⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact330, fact329, fact333, fact336, fact337, fact338, fact339, fact340, fact344, fact345, fact335, fact346, fact347, fact348, fact349, fact341, fact352, fact353, fact355, fact358, fact359, fact360, fact365, fact366, fact367, fact334, fact368, fact369, fact370, fact371, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact330) (dec_true fact329) (dec_true fact333) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact344) (dec_false fact345) (dec_false fact335) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_true fact341) (dec_true fact352) (dec_true fact353) (dec_false fact355) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact334) (dec_false fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact374, fact375⟩, realises120⟩
-- 0000000000001000110000000111111: sum(half-open-interval, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact377, fact378, fact379, fact380, fact383, fact382, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  Core.mk_realises 2114129920 (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact383) (dec_false fact382) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact412, fact413⟩, realises224⟩
-- 0000000000001000000000000000000: sum(circle, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact416, fact417, fact420, fact421, fact424, fact423, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact444, fact445, fact446, fact449, fact448, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact416) (dec_false fact417) (dec_false fact420) (dec_false fact421) (dec_false fact424) (dec_false fact423) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact449) (dec_false fact448) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact454, fact455⟩, realises230⟩
-- 0000010000011000000000000000000: sum(cantor-set, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact483, fact482, fact484, fact485, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (6176 : Nat).testBit i.val) :=
  Core.mk_realises 6176 (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact483) (dec_false fact482) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6176 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact488, fact489⟩, realises231⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
