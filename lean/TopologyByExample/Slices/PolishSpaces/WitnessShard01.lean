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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev sp1 := (ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)
private noncomputable abbrev sp2 := (ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp4 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev sp5 := ((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp6 := (ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → ℕ) := by
  have h2 : Nonempty (ℕ → ℕ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty ℝ := by
  have h5 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h7 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h6 : Nonempty ℝ := condition1
  let : Nonempty ℝ := h6
  have h8 : Nonempty (Set.Ico (0 : ℝ) 1) := condition2
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h8
  have h4 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h4
private theorem fact4 : ¬(PreconnectedSpace (sp2)) :=
  have _h3 : Nonempty (ℕ → ℕ) := condition0
  have _h9 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition3
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h12 : Nonempty (ℕ → ℕ) := condition0
  have _h13 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition3
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic81 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact7 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact8 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic83 _ _ _ Shared00.fact162 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact196 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact195 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact198 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic81 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(DiscreteTopology (sp2)) :=
  propLogic81 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact180 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact19 : ¬(CompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact176 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic82 _ _ _ Shared02.fact256 Shared00.fact168 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact24 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h52 : Nonempty (ℕ → ℕ) := condition0
  have _h53 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition3
  propLogic162 _ _ _ Shared00.fact45 Shared00.fact173 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact25 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact26 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared02.fact425 Shared02.fact220 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic163 _ _ _ _ _ _ _ _ _ _ Shared02.fact264 Shared00.fact193 Shared02.fact255 fact26 fact27 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic135 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact31 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ Shared02.fact262 Shared00.fact190 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact32 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact33 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic83 _ _ _ fact32 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h70 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h65 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact31 fact33 h70
  exact h65
private theorem fact35 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact156 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact36 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact37 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact32 fact36 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact38 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared02.fact413 Shared02.fact210 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact39 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact21 fact38 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact40 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared02.fact430 Shared02.fact219 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact41 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ Shared02.fact203 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact42 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared02.fact437 fact41 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact43 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact44 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ fact43 fact36 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact45 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact60 fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact233 Shared00.fact148 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact47 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact264 Shared00.fact193 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact48 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic150 _ _ _ Shared02.fact418 Shared02.fact216 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact49 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ Shared00.fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact50 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared02.fact436 Shared02.fact229 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact51 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact52 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact53 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact54 : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.LocalOrder.halfPlane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h106 : (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1))
  have h105 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic6 (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) fact54 h106
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty ℕ := by
  have h110 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h110
  have h109 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h110
    exact (inferInstance))
  exact h109
private theorem fact57 : ¬(PreconnectedSpace (sp6)) :=
  have _h108 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition3
  have _h111 : Nonempty ℕ := condition56
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact58 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h114 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition3
  have _h115 : Nonempty ℕ := condition56
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact59 : LocallyConnectedSpace (sp6) :=
  propLogic103 _ _ _ Shared00.fact173 Shared03.fact400 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact60 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact61 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic59 _ _ _ Shared00.fact162 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact62 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact63 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact196 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact64 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact195 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact65 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact198 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact67 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact185 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact68 : ¬(DiscreteTopology (sp6)) :=
  propLogic59 _ _ _ Shared00.fact160 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact69 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact180 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact70 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact71 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact72 : ¬(CompactSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact142 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact73 : LocallyCompactSpace (sp6) :=
  propLogic103 _ _ _ fact26 Shared03.fact401 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact74 : SigmaCompactSpace (sp6) :=
  propLogic103 _ _ _ fact50 Shared03.fact409 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact176 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact76 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic104 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact77 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h154 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition3
  have _h155 : Nonempty ℕ := condition56
  propLogic164 _ _ _ _ _ Shared00.fact195 Shared03.fact413 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact78 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ Shared00.fact193 Shared03.fact407 Shared00.fact168 Shared03.fact357 fact27 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic64 _ _ _ Shared00.fact183 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact82 : SecondCountableTopology (sp6) :=
  propLogic103 _ _ _ Shared00.fact190 Shared03.fact393 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact83 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h170 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h165 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact82 fact83 h170
  exact h165
private theorem fact85 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic59 _ _ _ Shared00.fact156 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact86 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic103 _ _ _ fact36 Shared03.fact381 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact87 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic103 _ _ _ fact38 Shared03.fact372 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact88 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic103 _ _ _ fact44 Shared03.fact420 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact89 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic103 _ _ _ Shared00.fact148 Shared03.fact361 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact90 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic103 _ _ _ Shared00.fact193 Shared03.fact407 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty Circle := by
  have h184 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h184
private theorem fact92 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h185 : Nonempty Circle := condition91
  have _h186 : Nonempty (ℕ → ℕ) := condition0
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact93 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h189 : Nonempty Circle := condition91
  have _h190 : Nonempty (ℕ → ℕ) := condition0
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact94 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic83 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact95 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact96 : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact42 Shared02.fact266 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact97 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact98 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic0 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact99 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact100 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact101 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic83 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact103 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic83 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact104 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact105 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact29 Shared00.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact106 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact107 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact108 : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic83 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact109 : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic83 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact110 : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic83 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact112 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic82 _ _ _ Shared02.fact31 Shared02.fact256 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nontrivial Circle := by
  have h231 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h231
private theorem fact114 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h232 : Nontrivial Circle := condition113
  have _h233 : Nonempty (ℕ → ℕ) := condition0
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared02.fact269 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact115 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact116 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic9 _ _ _ Shared02.fact10 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact117 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact118 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic132 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact119 : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact15 Shared02.fact262 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact120 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h248 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h243 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact119 fact120 h248
  exact h243
private theorem fact122 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact11 Shared00.fact26 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact123 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact12 Shared00.fact32 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact124 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact17 Shared00.fact21 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact125 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact46 Shared00.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact126 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact6 Shared02.fact233 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact127 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ Shared02.fact14 Shared02.fact264 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty (ℕ → Bool) := by
  have h263 : Nonempty (ℕ → Bool) := inferInstance
  exact h263
private theorem fact129 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h262 : Nonempty Circle := condition91
  have _h264 : Nonempty (ℕ → Bool) := condition128
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact130 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h267 : Nonempty Circle := condition91
  have _h268 : Nonempty (ℕ → Bool) := condition128
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic0 _ _ _ Shared00.fact584 fact132 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact134 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact135 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact137 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact139 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact140 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact142 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared02.fact3 Shared03.fact241 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact143 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact144 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h297 : Nontrivial Circle := condition113
  have _h298 : Nonempty (ℕ → Bool) := condition128
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared03.fact250 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact146 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact147 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic132 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact148 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic154 _ _ _ _ _ Shared02.fact3 Shared03.fact241 Shared02.fact20 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := by
  have h310 : Nonempty Circle := condition91
  let : Nonempty Circle := h310
  have h309 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  exact h309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty Bool := by
  have h313 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h313
  have h312 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h313
    exact (inferInstance))
  exact h312
private theorem fact151 : ¬(PreconnectedSpace (sp5)) :=
  have _h311 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition149
  have _h314 : Nonempty Bool := condition150
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact152 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h317 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition149
  have _h318 : Nonempty Bool := condition150
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact153 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic81 _ _ _ fact94 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact155 : T1Space (sp5) :=
  propLogic79 _ _ _ fact96 Shared03.fact269 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ fact97 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact157 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact155 fact156 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact158 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ fact99 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact159 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ fact100 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact160 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic81 _ _ _ fact101 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic81 _ _ _ fact102 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact162 : ¬(DiscreteTopology (sp5)) :=
  propLogic81 _ _ _ fact103 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact163 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic81 _ _ _ fact104 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact164 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic79 _ _ _ fact105 Shared01.fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact165 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact166 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact167 : ¬(CompactSpace (sp5)) :=
  propLogic81 _ _ _ fact108 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact168 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic81 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact169 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic81 _ _ _ fact110 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact170 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact171 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic105 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact172 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h359 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition149
  have _h360 : Nonempty Bool := condition150
  propLogic162 _ _ _ fact94 Shared02.fact536 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact174 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ _ fact116 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact176 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic132 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact177 : SecondCountableTopology (sp5) :=
  propLogic79 _ _ _ fact119 Shared03.fact251 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic81 _ _ _ fact120 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h375 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h370 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact177 fact178 h375
  exact h370
private theorem fact180 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic79 _ _ _ fact122 Shared02.fact550 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact181 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact123 Shared02.fact551 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact182 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact124 Shared02.fact522 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact183 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact125 Shared02.fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ fact126 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact185 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ fact127 Shared03.fact252 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition186 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h390 : Nonempty Circle := condition91
  let : Nonempty Circle := h390
  have h389 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h389
private theorem fact187 : ¬(PreconnectedSpace (sp4)) :=
  have _h391 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition186
  have _h392 : Nonempty ℕ := condition56
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h395 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition186
  have _h396 : Nonempty ℕ := condition56
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact189 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic81 _ _ _ Shared00.fact577 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact190 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact191 : T1Space (sp4) :=
  propLogic79 _ _ _ Shared00.fact584 Shared03.fact397 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact192 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic81 _ _ _ fact132 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact193 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact191 fact192 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact194 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic81 _ _ _ fact134 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact195 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic81 _ _ _ fact135 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic81 _ _ _ fact136 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic81 _ _ _ fact137 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact198 : ¬(DiscreteTopology (sp4)) :=
  propLogic81 _ _ _ fact138 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact199 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic81 _ _ _ fact139 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact200 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic79 _ _ _ Shared00.fact567 Shared03.fact385 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact201 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact202 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact187 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact203 : ¬(CompactSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact204 : LocallyCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact576 Shared03.fact401 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact205 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact581 Shared03.fact409 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic83 _ _ _ Shared02.fact148 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact207 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic105 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h437 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition186
  have _h438 : Nonempty ℕ := condition56
  propLogic162 _ _ _ Shared00.fact577 Shared03.fact400 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact210 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ _ Shared00.fact553 Shared03.fact369 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic132 _ _ _ Shared02.fact154 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact213 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared00.fact578 Shared03.fact393 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic81 _ _ _ Shared00.fact564 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h453 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h448 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact213 fact214 h453
  exact h448
private theorem fact216 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact562 Shared03.fact376 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact217 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact565 Shared03.fact381 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact218 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact561 Shared03.fact372 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact219 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact587 Shared03.fact420 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact551 Shared03.fact361 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact579 Shared03.fact407 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact222 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h467 : Nonempty Circle := condition91
  have _h468 : Nonempty ℕ := condition56
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact223 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h471 : Nonempty Circle := condition91
  have _h472 : Nonempty ℕ := condition56
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact224 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact34 Shared03.fact400 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact225 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact226 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact42 Shared03.fact397 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact227 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact228 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic0 _ _ _ fact226 fact227 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact229 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact230 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact231 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact233 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact235 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact29 Shared03.fact385 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact236 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact237 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact222 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact238 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic83 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact239 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact33 Shared03.fact401 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact240 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact41 Shared03.fact409 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact241 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact242 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h513 : Nontrivial Circle := condition113
  have _h514 : Nonempty ℕ := condition56
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared03.fact413 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact244 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact245 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact10 Shared03.fact369 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact247 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact248 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact15 Shared03.fact393 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact249 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h529 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h524 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact248 fact249 h529
  exact h524
private theorem fact251 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact11 Shared03.fact376 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact252 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact12 Shared03.fact381 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact253 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact17 Shared03.fact372 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact254 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact46 Shared03.fact420 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact255 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact6 Shared03.fact361 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact256 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic79 _ _ _ Shared02.fact14 Shared03.fact407 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact257 : ¬(PreconnectedSpace (sp3)) :=
  have _h543 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition186
  have _h544 : Nonempty Bool := condition150
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact258 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h547 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition186
  have _h548 : Nonempty Bool := condition150
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact259 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic81 _ _ _ Shared00.fact577 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact260 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact261 : T1Space (sp3) :=
  propLogic79 _ _ _ Shared00.fact584 Shared03.fact269 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic81 _ _ _ fact132 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact264 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic81 _ _ _ fact134 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic81 _ _ _ fact135 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic81 _ _ _ fact136 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic81 _ _ _ fact137 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact268 : ¬(DiscreteTopology (sp3)) :=
  propLogic81 _ _ _ fact138 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic81 _ _ _ fact139 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact270 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic79 _ _ _ Shared00.fact567 Shared01.fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact271 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact272 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact257 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact273 : CompactSpace (sp3) :=
  propLogic79 _ _ _ fact142 Shared03.fact240 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact274 : LocallyCompactSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact576 Shared03.fact280 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact275 : SigmaCompactSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact581 Shared01.fact80 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact277 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic105 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact278 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h589 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition186
  have _h590 : Nonempty Bool := condition150
  propLogic162 _ _ _ Shared00.fact577 Shared02.fact536 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact280 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ _ Shared00.fact553 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact282 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic132 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact283 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic154 _ _ _ _ _ fact142 Shared03.fact240 fact148 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact284 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic81 _ _ _ Shared00.fact564 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact285 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact562 Shared02.fact550 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact286 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact565 Shared02.fact551 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact287 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact561 Shared02.fact522 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact288 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact587 Shared02.fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact289 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact551 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact290 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ Shared00.fact579 Shared03.fact252 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact291 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h617 : Nonempty Circle := condition91
  have _h618 : Nonempty Bool := condition150
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h621 : Nonempty Circle := condition91
  have _h622 : Nonempty Bool := condition150
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact293 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact34 Shared02.fact536 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact295 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact42 Shared03.fact269 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact297 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic0 _ _ _ fact295 fact296 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact298 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact299 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact300 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact301 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact302 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact304 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact29 Shared01.fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact305 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact306 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact307 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact3 Shared03.fact240 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact308 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact33 Shared03.fact280 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact309 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact41 Shared01.fact80 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact311 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic104 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h663 : Nontrivial Circle := condition113
  have _h664 : Nonempty Bool := condition150
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared03.fact249 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact313 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact314 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact10 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact316 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic64 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact317 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic158 _ _ _ _ _ Shared02.fact3 Shared03.fact240 Shared02.fact20 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact11 Shared02.fact550 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact320 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact12 Shared02.fact551 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact321 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact17 Shared02.fact522 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact322 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact46 Shared02.fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact6 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact324 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact14 Shared03.fact252 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact325 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h691 : Nonempty Circle := condition91
  have _h692 : Nonempty ℕ := condition56
  propLogic83 _ _ _ Shared02.fact108 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact326 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h695 : Nonempty Circle := condition91
  have _h696 : Nonempty ℕ := condition56
  propLogic83 _ _ _ Shared00.fact14 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact327 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact34 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact328 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic134 _ _ _ Shared02.fact27 Shared02.fact107 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact329 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic5 _ _ fact328 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact330 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h705 : Nonempty Circle := condition91
  have _h706 : Nonempty ℕ := condition56
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact331 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h709 : Nonempty Circle := condition91
  have _h710 : Nonempty ℕ := condition56
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact332 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h713 : Nonempty Circle := condition91
  have _h714 : Nonempty ℕ := condition56
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact333 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h717 : Nonempty Circle := condition91
  have _h718 : Nonempty ℕ := condition56
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact334 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h721 : Nonempty Circle := condition91
  have _h722 : Nonempty ℕ := condition56
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact335 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have _h725 : Nonempty ℕ := condition56
  propLogic52 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact336 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h728 : Nonempty Circle := condition91
  have _h729 : Nonempty ℕ := condition56
  propLogic135 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact337 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h732 : Nonempty Circle := condition91
  have _h733 : Nonempty ℕ := condition56
  propLogic155 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact29 Shared03.fact371 Shared03.fact413 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact338 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact9 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact339 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic135 _ _ _ Shared02.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact340 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h740 : Nonempty Circle := condition91
  have _h741 : Nonempty ℕ := condition56
  propLogic83 _ _ _ Shared03.fact359 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact341 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact33 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact342 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact41 Shared03.fact409 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic82 _ _ _ Shared02.fact37 Shared02.fact148 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact344 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic81 _ _ _ Shared02.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact345 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact30 Shared00.fact217 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact346 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact2 Shared00.fact204 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact347 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic165 _ _ _ _ _ Shared02.fact10 Shared03.fact357 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact348 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact0 Shared03.fact388 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact349 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h760 : Nonempty Circle := condition91
  have _h761 : Nonempty ℕ := condition56
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact350 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h764 : Nonempty Circle := condition91
  have _h765 : Nonempty ℕ := condition56
  propLogic137 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact351 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h768 : Nonempty Circle := condition91
  have _h769 : Nonempty ℕ := condition56
  propLogic135 _ _ _ Shared02.fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact352 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact16 Shared00.fact225 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact353 : T1Space ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact42 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact354 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic85 _ _ _ _ _ fact342 fact352 fact353 fact337 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact355 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact356 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact17 Shared03.fact372 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact357 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact15 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact358 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ Shared02.fact18 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
private theorem fact359 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have _h787 : Nonempty ℕ := condition56
  propLogic97 _ _ _ Shared03.fact357 fact358 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic19 _ _ _ _ fact357 fact359 fact356 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact361 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact6 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact362 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared02.fact14 Shared03.fact407 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact363 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h795 : Nonempty Circle := condition91
  have _h796 : Nonempty Bool := condition150
  propLogic69 _ _ _ Shared03.fact283 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact364 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h799 : Nonempty Circle := condition91
  have _h800 : Nonempty Bool := condition150
  propLogic69 _ _ _ Shared01.fact48 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact365 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact34 Shared02.fact536 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact366 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic150 _ _ _ Shared02.fact27 Shared03.fact262 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact367 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic5 _ _ fact366 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact368 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h809 : Nonempty Circle := condition91
  have _h810 : Nonempty Bool := condition150
  propLogic59 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact369 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h813 : Nonempty Circle := condition91
  have _h814 : Nonempty Bool := condition150
  propLogic59 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact370 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h817 : Nonempty Circle := condition91
  have _h818 : Nonempty Bool := condition150
  propLogic59 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact371 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h821 : Nonempty Circle := condition91
  have _h822 : Nonempty Bool := condition150
  propLogic59 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact372 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h825 : Nonempty Circle := condition91
  have _h826 : Nonempty Bool := condition150
  propLogic59 _ _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact373 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have _h829 : Nonempty Bool := condition150
  propLogic52 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact374 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h832 : Nonempty Circle := condition91
  have _h833 : Nonempty Bool := condition150
  propLogic64 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact375 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h836 : Nonempty Circle := condition91
  have _h837 : Nonempty Bool := condition150
  propLogic100 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact29 Shared01.fact50 Shared03.fact249 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact376 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic59 _ _ _ Shared02.fact9 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact377 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic64 _ _ _ Shared02.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact378 : CompactSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact3 Shared03.fact240 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact379 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact33 Shared03.fact280 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact380 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact41 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact381 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic72 _ _ _ Shared02.fact37 Shared01.fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact382 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic59 _ _ _ Shared02.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact383 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact30 Shared03.fact273 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact384 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact2 Shared03.fact272 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact385 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic98 _ _ _ _ _ Shared02.fact10 Shared03.fact243 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact386 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact0 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h862 : Nonempty Circle := condition91
  have _h863 : Nonempty Bool := condition150
  propLogic64 _ _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact388 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h866 : Nonempty Circle := condition91
  have _h867 : Nonempty Bool := condition150
  propLogic160 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact389 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h870 : Nonempty Circle := condition91
  have _h871 : Nonempty Bool := condition150
  propLogic64 _ _ _ Shared02.fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact390 : RegularSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact16 Shared03.fact287 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact391 : T1Space ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact42 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact392 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic85 _ _ _ _ _ fact380 fact390 fact391 fact375 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact393 : TopologyByExample.CWComplexSpace Bool :=
  propLogic2 _ _ Shared03.fact243 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
private theorem fact394 : TopologyByExample.CWComplexSpace ((Circle) × (Bool)) :=
  propLogic166 _ _ _ _ _ Shared02.fact13 fact393 Shared02.fact33 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact395 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic31 _ _ _ fact394 fact378 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact396 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact17 Shared02.fact522 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact397 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact15 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact398 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have _h891 : Nonempty Bool := condition150
  propLogic97 _ _ _ Shared03.fact243 fact358 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact399 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic19 _ _ _ _ fact397 fact398 fact396 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact400 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact6 Shared03.fact244 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact401 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic56 _ _ _ Shared02.fact14 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact402 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact8 Shared03.fact445 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact403 : TopologyByExample.PathPreconnectedSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact7 Shared03.fact470 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact404 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact34 Shared03.fact464 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact405 : ¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval)) :=
  propLogic134 _ _ _ Shared02.fact27 Shared03.fact459 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact406 : ¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval)) :=
  propLogic5 _ _ fact405 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle × unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition407 : Nonempty unitInterval := by
  have h910 : Nonempty unitInterval := inferInstance
  exact h910
private theorem fact408 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval)) :=
  have _h909 : Nonempty Circle := condition91
  have _h911 : Nonempty unitInterval := condition407
  propLogic167 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact409 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h914 : Nonempty Circle := condition91
  have _h915 : Nonempty unitInterval := condition407
  propLogic167 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact410 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h918 : Nonempty Circle := condition91
  have _h919 : Nonempty unitInterval := condition407
  propLogic167 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact411 : ¬(ZeroDimensionalSpace (Circle × unitInterval)) :=
  have _h922 : Nonempty Circle := condition91
  have _h923 : Nonempty unitInterval := condition407
  propLogic167 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (unitInterval)))
private theorem fact412 : ¬(TopologyByExample.ScatteredSpace (Circle × unitInterval)) :=
  have _h926 : Nonempty Circle := condition91
  have _h927 : Nonempty unitInterval := condition407
  propLogic167 _ _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (unitInterval)))
private theorem fact413 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h930 : Nonempty unitInterval := condition407
  propLogic7 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact414 : ¬(TopologyByExample.PunctiformSpace (Circle × unitInterval)) :=
  have _h933 : Nonempty Circle := condition91
  have _h934 : Nonempty unitInterval := condition407
  propLogic168 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact415 : CountablyCompactSpace Circle :=
  propLogic4 _ _ Shared02.fact3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact416 : BaireSpace Circle :=
  propLogic9 _ _ _ fact415 Shared02.fact16 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact417 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) :=
  have _h941 : Nonempty Circle := condition91
  have _h942 : Nonempty unitInterval := condition407
  propLogic169 _ _ _ _ _ _ _ _ _ _ _ _ _ fact416 Shared02.fact42 Shared02.fact31 Shared03.fact478 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact418 : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic167 _ _ _ Shared02.fact9 («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem fact419 : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogic168 _ _ _ Shared02.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact420 : CompactSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact3 Shared03.fact438 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact421 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact33 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact422 : SigmaCompactSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact41 Shared03.fact476 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact423 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval)) :=
  propLogic170 _ _ _ Shared02.fact37 Shared03.fact468 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact424 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic167 _ _ _ Shared02.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
private theorem fact425 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact427 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact6 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact428 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact14 Shared03.fact475 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact429 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic171 _ _ _ _ _ _ fact427 fact428 fact402 fact421 fact426 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact430 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic6 _ _ fact426 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact431 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h969 : Nonempty Circle := condition91
  have _h970 : Nonempty unitInterval := condition407
  propLogic168 _ _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact432 : ¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder) :=
  have _h973 : Nonempty Circle := condition91
  have _h974 : Nonempty unitInterval := condition407
  propLogic172 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact433 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval)) :=
  have _h977 : Nonempty Circle := condition91
  have _h978 : Nonempty unitInterval := condition407
  propLogic134 _ _ _ Shared02.fact44 Shared03.fact479 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (unitInterval)))
private theorem fact434 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem fact435 : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogic173 _ _ _ _ _ Shared02.fact13 Shared03.fact452 Shared02.fact33 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact436 : TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic31 _ _ _ fact435 fact420 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (Circle × unitInterval)))
private theorem fact437 : TopologyByExample.CountableDimensionalSpace (Circle × unitInterval) :=
  propLogic8 _ _ _ Shared02.fact17 Shared03.fact449 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (unitInterval)))
private theorem fact438 : NormalSpace (Circle × unitInterval) :=
  propLogic174 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact3 Shared02.fact16 Shared02.fact15 Shared03.fact466 Shared03.fact451 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact439 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic31 _ _ _ fact438 fact436 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition440 : Nonempty TopologyByExample.ClopenDispersionTree.Space := by
  have h991 : Nonempty TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h991
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition441 : Nonempty TopologyByExample.RSWSpace := by
  have h993 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h993
private theorem fact442 : ¬(PreconnectedSpace (sp0)) :=
  have _h992 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition440
  have _h994 : Nonempty TopologyByExample.RSWSpace := condition441
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact443 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h997 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition440
  have _h998 : Nonempty TopologyByExample.RSWSpace := condition441
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact444 : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact445 : TopologyByExample.BiconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact446 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact447 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic4 _ _ fact446 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact448 : T2Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact449 : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) := TopologyByExample.clopenDispersionTree_not_subsingleton
private theorem fact450 : ¬(LocallyConnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic33 _ _ _ _ fact445 fact448 fact449 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact451 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic81 _ _ _ fact450 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact452 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact442 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact453 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact452 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact454 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic28 _ _ _ fact445 fact448 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact455 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic79 _ _ _ fact454 Shared02.fact272 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact456 : PreconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact457 : ¬(TotallyDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic37 _ _ _ fact456 fact449 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact458 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic81 _ _ _ fact457 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact459 : ¬(TotallySeparatedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic5 _ _ fact457 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact460 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic81 _ _ _ fact459 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact461 : T1Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact462 : T0Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact463 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic35 _ _ _ fact462 fact459 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ fact463 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact465 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic87 _ _ _ fact461 fact457 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact466 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic81 _ _ _ fact465 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact467 : ¬(DiscreteTopology TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic32 _ _ _ fact456 fact449 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact468 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ fact467 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact469 : TopologyByExample.PunctiformSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic14 _ _ _ fact448 fact445 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact470 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic79 _ _ _ fact469 Shared02.fact260 («conditional_rule.sum-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact471 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact472 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic79 _ _ _ fact471 Shared01.fact427 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact473 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact443 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact474 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact442 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact475 : ¬(CompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic175 _ _ _ _ fact448 fact445 fact449 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact476 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ fact475 («conditional_rule.sum-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact477 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic93 _ _ _ _ fact448 fact445 fact449 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact478 : ¬(LocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact479 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic81 _ _ _ fact478 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact480 : ParacompactSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact481 : NormalSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic9 _ _ _ fact480 fact448 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact482 : ¬(SigmaCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic176 _ _ _ _ _ fact448 fact481 fact445 fact449 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact483 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic81 _ _ _ fact482 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact484 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared01.fact429 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact485 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic105 _ _ _ Shared01.fact428 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := by
  have h1079 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1079
private theorem fact487 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1080 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition486
  have _h1081 : Nonempty TopologyByExample.RSWSpace := condition441
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ fact456 Shared02.fact259 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact488 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact489 : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact490 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact491 : BaireSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact492 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic60 _ _ _ _ fact444 fact461 fact449 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact493 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic91 _ _ _ _ _ fact456 fact489 fact491 fact492 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact494 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1094 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition486
  have _h1095 : Nonempty TopologyByExample.RSWSpace := condition441
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ fact490 Shared02.fact238 fact456 Shared02.fact259 fact493 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact495 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact488 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact496 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic132 _ _ _ Shared01.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact497 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ fact489 Shared02.fact239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact498 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic20 _ _ _ fact456 fact450 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact499 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic81 _ _ _ fact498 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1108 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1101 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact497 fact499 h1108
  exact h1101
private theorem fact501 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact252 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact502 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact251 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact503 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact243 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact504 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact505 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ fact446 Shared02.fact234 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact506 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ fact490 Shared02.fact238 («conditional_rule.sum-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition507 : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h1125 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h1125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition508 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := by
  have h1124 : Nonempty Circle := condition91
  let : Nonempty Circle := h1124
  have h1126 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  let : Nonempty TopologyByExample.RealProjectiveThreeSpace := h1126
  have h1123 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
  exact h1123
private theorem fact509 : ¬(PreconnectedSpace (sp1)) :=
  have _h1122 : Nonempty (ℕ → Bool) := condition128
  have _h1127 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic59 _ _ _ Shared00.fact74 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact510 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1130 : Nonempty (ℕ → Bool) := condition128
  have _h1131 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic59 _ _ _ Shared00.fact106 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact511 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h1134 : Nonempty (ℕ → Bool) := condition128
  have _h1135 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact512 : ¬(DiscreteTopology (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1140 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic7 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact513 : ¬(Subsingleton (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic5 _ _ fact512 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact514 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic150 _ _ _ Shared00.fact125 fact513 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact515 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact514 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact516 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1148 : Nonempty Circle := condition91
  have _h1149 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic167 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact517 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h1151 : Nonempty (ℕ → Bool) := condition128
  have _h1152 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic69 _ _ _ fact516 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact518 : ¬(TotallyDisconnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1156 : Nonempty Circle := condition91
  have _h1157 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic167 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact519 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h1159 : Nonempty (ℕ → Bool) := condition128
  have _h1160 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic69 _ _ _ fact518 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact520 : ¬(TotallySeparatedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1164 : Nonempty Circle := condition91
  have _h1165 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic167 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact521 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h1167 : Nonempty (ℕ → Bool) := condition128
  have _h1168 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic69 _ _ _ fact520 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact522 : ¬(ZeroDimensionalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1172 : Nonempty Circle := condition91
  have _h1173 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic167 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact523 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1175 : Nonempty (ℕ → Bool) := condition128
  have _h1176 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic69 _ _ _ fact522 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact524 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h1179 : Nonempty (ℕ → Bool) := condition128
  have _h1180 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact525 : ¬(DiscreteTopology (sp1)) :=
  have _h1183 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic52 _ _ Shared03.fact263 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact526 : ¬(TopologyByExample.PunctiformSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1187 : Nonempty Circle := condition91
  have _h1188 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic168 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact527 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h1190 : Nonempty (ℕ → Bool) := condition128
  have _h1191 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic63 _ _ _ fact526 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact528 : CompactSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_compactSpace
private theorem fact529 : SigmaCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact530 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_admitsTopologicalGroupStructure
private theorem fact531 : CompletelyRegularSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact532 : RegularSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact533 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_cwComplexSpace
private theorem fact534 : T2Space TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact535 : T1Space TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact536 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_dimAtMostOne
private theorem fact537 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic126 _ _ _ _ _ fact529 fact532 fact535 fact536 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact538 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1207 : Nonempty Circle := condition91
  have _h1208 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic177 _ _ _ fact537 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact539 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h1210 : Nonempty (ℕ → Bool) := condition128
  have _h1211 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic63 _ _ _ fact538 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact540 : ¬(ContractibleSpace (sp1)) :=
  propLogic59 _ _ _ Shared00.fact77 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact541 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic64 _ _ _ Shared00.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact542 : CompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact3 fact528 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact543 : CompactSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact241 fact542 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact544 : LocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic31 _ _ _ fact533 fact528 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact545 : LocallyCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact33 fact544 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact546 : LocallyCompactSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact281 fact545 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact547 : SigmaCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact41 fact529 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact548 : SigmaCompactSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact296 fact547 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact549 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact550 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace) :=
  have _h1236 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic25 _ _ fact549 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact551 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic170 _ _ _ Shared02.fact37 fact550 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact552 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic72 _ _ _ Shared03.fact405 fact551 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact553 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic59 _ _ _ Shared03.fact275 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact554 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact555 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact554 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact556 : TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact30 fact555 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact557 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact274 fact556 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact558 : TopologyByExample.BihomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact2 fact554 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact559 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic56 _ _ _ Shared00.fact66 fact558 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact560 : T2Space (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact35 fact534 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact561 : T2Space (sp1) :=
  propLogic56 _ _ _ Shared02.fact302 fact560 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact562 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic31 _ _ _ fact533 fact528 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-metrizable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact563 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic31 _ _ _ fact533 fact528 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact564 : SecondCountableTopology TopologyByExample.RealProjectiveThreeSpace :=
  propLogic8 _ _ _ fact562 fact563 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact565 : SecondCountableTopology (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact15 fact564 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact566 : SecondCountableTopology (sp1) :=
  propLogic56 _ _ _ Shared03.fact289 fact565 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact567 : RegularSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact16 fact532 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact568 : RegularSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact288 fact567 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact569 : TopologyByExample.KCSpace Circle :=
  propLogic2 _ _ Shared02.fact35 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
private theorem fact570 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
private theorem fact571 : TopologyByExample.KCSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact572 : TopologyByExample.WellFilteredSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact573 : TopologyByExample.WellFilteredSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ fact570 fact572 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact574 : BaireSpace (sp1) :=
  have _h1284 : Nonempty (ℕ → Bool) := condition128
  have _h1285 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic178 _ _ _ _ _ _ _ Shared03.fact267 fact545 fact573 («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact575 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic179 _ _ _ _ _ _ _ _ fact561 fact566 fact557 fact568 fact574 fact527 fact511 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (sp1)) (h7 := h7))
private theorem fact576 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact0 fact530 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact577 : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) :=
  propLogic56 _ _ _ Shared00.fact61 fact576 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact578 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h1293 : Nonempty (ℕ → Bool) := condition128
  have _h1294 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact579 : ¬(∃ o : LinearOrder (Circle × TopologyByExample.RealProjectiveThreeSpace), @OrderTopology (Circle × TopologyByExample.RealProjectiveThreeSpace) _ o.toPreorder) :=
  have _h1298 : Nonempty Circle := condition91
  have _h1299 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic172 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact580 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h1301 : Nonempty (ℕ → Bool) := condition128
  have _h1302 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic131 _ _ _ _ _ fact542 fact579 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact581 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_eulerCharacteristicZero
private theorem fact582 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectiveThreeSpace) :=
  have _h1307 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic106 _ _ fact581 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact583 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1309 : Nonempty Circle := condition91
  have _h1310 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic134 _ _ _ Shared02.fact44 fact582 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact584 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h1312 : Nonempty (ℕ → Bool) := condition128
  have _h1313 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic63 _ _ _ fact583 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact585 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1317 : Nonempty Circle := condition91
  have _h1318 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition507
  propLogic177 _ _ _ fact536 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact586 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h1320 : Nonempty (ℕ → Bool) := condition128
  have _h1321 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition508
  propLogic63 _ _ _ fact585 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact587 : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic173 _ _ _ _ _ Shared02.fact13 fact533 Shared02.fact33 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact588 : TopologyByExample.FiniteDimensionalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic31 _ _ _ fact587 fact542 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact589 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic129 _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact260 fact542 fact588 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact590 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic31 _ _ _ fact533 fact528 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact591 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic80 _ _ _ _ fact590 fact564 fact532 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact592 : TopologyByExample.CountableDimensionalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact17 fact591 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact593 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact257 fact592 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact594 : NormalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic8 _ _ _ fact528 fact534 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact595 : PerfectlyNormalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact596 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2 _ _ fact595 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact597 : NormalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic174 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact3 Shared02.fact16 Shared02.fact15 fact594 fact596 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact598 : PerfectlyNormalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic180 _ _ _ _ _ _ _ _ Shared02.fact3 Shared02.fact35 Shared02.fact18 fact528 fact534 fact595 Shared02.fact15 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact599 : TopologyByExample.CountablyParacompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic2 _ _ fact598 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact600 : NormalSpace (sp1) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact288 Shared03.fact289 fact597 fact599 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact601 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic31 _ _ _ fact600 fact589 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp1)))
private theorem fact602 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic9 _ _ _ fact562 fact549 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact603 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact6 fact602 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact604 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact245 fact603 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact605 : TopologicalSpace.SeparableSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ _ Shared02.fact14 fact563 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact606 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic56 _ _ _ Shared03.fact253 fact605 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact607 : ¬(PreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1364 : Nonempty (ℕ → Bool) := condition128
  have _h1365 : Nonempty Circle := condition91
  propLogic59 _ _ _ Shared00.fact74 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact608 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1368 : Nonempty (ℕ → Bool) := condition128
  have _h1369 : Nonempty Circle := condition91
  propLogic59 _ _ _ Shared00.fact106 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact609 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1372 : Nonempty (ℕ → Bool) := condition128
  have _h1373 : Nonempty Circle := condition91
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact610 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (Circle))) :=
  propLogic150 _ _ _ Shared00.fact125 Shared02.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact611 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (Circle))) :=
  propLogic5 _ _ fact610 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (Circle))))
private theorem fact612 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1380 : Nonempty (ℕ → Bool) := condition128
  have _h1381 : Nonempty Circle := condition91
  propLogic69 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact613 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1384 : Nonempty (ℕ → Bool) := condition128
  have _h1385 : Nonempty Circle := condition91
  propLogic69 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact614 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1388 : Nonempty (ℕ → Bool) := condition128
  have _h1389 : Nonempty Circle := condition91
  propLogic69 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact615 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (Circle))) :=
  have _h1392 : Nonempty (ℕ → Bool) := condition128
  have _h1393 : Nonempty Circle := condition91
  propLogic69 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact616 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (Circle))) :=
  have _h1396 : Nonempty (ℕ → Bool) := condition128
  have _h1397 : Nonempty Circle := condition91
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact617 : ¬(DiscreteTopology ((ℕ → Bool) × (Circle))) :=
  have _h1400 : Nonempty Circle := condition91
  propLogic52 _ _ Shared03.fact263 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact618 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle))) :=
  have _h1403 : Nonempty (ℕ → Bool) := condition128
  have _h1404 : Nonempty Circle := condition91
  propLogic63 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact619 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (Circle))) :=
  have _h1407 : Nonempty (ℕ → Bool) := condition128
  have _h1408 : Nonempty Circle := condition91
  propLogic130 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact267 Shared03.fact270 Shared03.fact275 Shared02.fact43 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact620 : ¬(ContractibleSpace ((ℕ → Bool) × (Circle))) :=
  propLogic59 _ _ _ Shared00.fact77 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact621 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (Circle))) :=
  propLogic64 _ _ _ Shared00.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact622 : CompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact241 Shared02.fact3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact623 : LocallyCompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact281 Shared02.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact624 : SigmaCompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact296 Shared02.fact41 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact625 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (Circle))) :=
  propLogic72 _ _ _ Shared03.fact405 Shared02.fact37 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact626 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (Circle))) :=
  propLogic59 _ _ _ Shared03.fact275 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact627 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact274 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact628 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared00.fact66 Shared02.fact2 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact629 : T2Space ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared02.fact302 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact630 : SecondCountableTopology ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact289 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact631 : RegularSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact288 Shared02.fact16 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact632 : BaireSpace ((ℕ → Bool) × (Circle)) :=
  have _h1436 : Nonempty (ℕ → Bool) := condition128
  have _h1437 : Nonempty Circle := condition91
  propLogic178 _ _ _ _ _ _ _ Shared03.fact267 Shared02.fact33 fact570 («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact633 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic179 _ _ _ _ _ _ _ _ fact629 fact630 fact627 fact631 fact632 fact618 fact609 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → Bool) × (Circle))) (h7 := h7))
private theorem fact634 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared00.fact61 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact635 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle))) :=
  have _h1443 : Nonempty (ℕ → Bool) := condition128
  have _h1444 : Nonempty Circle := condition91
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact636 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (Circle)), @OrderTopology ((ℕ → Bool) × (Circle)) _ o.toPreorder) :=
  have _h1447 : Nonempty (ℕ → Bool) := condition128
  have _h1448 : Nonempty Circle := condition91
  propLogic131 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact637 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (Circle))) :=
  have _h1451 : Nonempty (ℕ → Bool) := condition128
  have _h1452 : Nonempty Circle := condition91
  propLogic63 _ _ _ Shared02.fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact638 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (Circle)) :=
  propLogic128 _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact260 Shared02.fact3 Shared02.fact11 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact639 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (Circle)) :=
  propLogic129 _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact260 Shared02.fact3 Shared02.fact12 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact640 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact257 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact641 : NormalSpace ((ℕ → Bool) × (Circle)) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact288 Shared03.fact289 Shared02.fact36 Shared02.fact19 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact642 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (Circle)) :=
  propLogic31 _ _ _ fact641 fact639 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (Circle))))
private theorem fact643 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact245 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact644 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (Circle)) :=
  propLogic56 _ _ _ Shared03.fact253 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (Circle)))
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact4, fact5, fact6, fact7, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact8, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact28, fact29, fact30, fact34, fact33, fact35, fact37, fact39, fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact8) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact34) (dec_false fact33) (dec_false fact35) (dec_true fact37) (dec_true fact39) (dec_true fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact46, fact47⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨Shared00.fact154, Shared00.fact177, Shared00.fact173, fact48, fact49, Shared00.fact196, Shared00.fact195, Shared00.fact198, Shared00.fact201, Shared00.fact185, Shared00.fact160, Shared00.fact180, Shared00.fact162, Shared00.fact155, Shared00.fact161, Shared00.fact142, fact26, fact50, Shared00.fact176, Shared00.fact168, fact51, fact52, fact27, fact53, Shared00.fact183, fact55, fact32, Shared00.fact156, fact36, fact38, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true Shared00.fact154) (dec_true Shared00.fact177) (dec_true Shared00.fact173) (dec_false fact48) (dec_false fact49) (dec_false Shared00.fact196) (dec_false Shared00.fact195) (dec_false Shared00.fact198) (dec_false Shared00.fact201) (dec_false Shared00.fact185) (dec_false Shared00.fact160) (dec_false Shared00.fact180) (dec_false Shared00.fact162) (dec_true Shared00.fact155) (dec_false Shared00.fact161) (dec_false Shared00.fact142) (dec_true fact26) (dec_true fact50) (dec_false Shared00.fact176) (dec_false Shared00.fact168) (dec_false fact51) (dec_false fact52) (dec_false fact27) (dec_false fact53) (dec_false Shared00.fact183) (dec_false fact55) (dec_false fact32) (dec_false Shared00.fact156) (dec_true fact36) (dec_true fact38) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared00.fact148, Shared00.fact193⟩, realises76⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact57, fact58, fact59, fact60, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact61, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact84, fact83, fact85, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact61) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact84) (dec_false fact83) (dec_false fact85) (dec_true fact86) (dec_true fact87) (dec_true fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact89, fact90⟩, realises83⟩
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact92, fact93, fact94, fact95, fact98, fact97, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact114, fact115, fact116, fact117, fact118, fact121, fact120, fact122, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact98) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact121) (dec_false fact120) (dec_true fact122) (dec_true fact123) (dec_true fact124) (dec_true fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact126, fact127⟩, realises142⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact129, fact130, Shared00.fact577, fact131, fact133, fact132, fact134, fact135, fact136, fact137, fact138, fact139, Shared00.fact567, fact140, fact141, fact142, Shared00.fact576, Shared00.fact581, fact143, Shared00.fact574, fact144, fact145, Shared00.fact553, fact146, fact147, fact148, Shared00.fact564, Shared00.fact562, Shared00.fact565, Shared00.fact561, Shared00.fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact129) (dec_false fact130) (dec_false Shared00.fact577) (dec_false fact131) (dec_false fact133) (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true Shared00.fact567) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_true Shared00.fact576) (dec_true Shared00.fact581) (dec_false fact143) (dec_false Shared00.fact574) (dec_false fact144) (dec_false fact145) (dec_true Shared00.fact553) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false Shared00.fact564) (dec_true Shared00.fact562) (dec_true Shared00.fact565) (dec_true Shared00.fact561) (dec_true Shared00.fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared00.fact551, Shared00.fact579⟩, realises144⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact151, fact152, fact153, fact154, fact157, fact156, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact179, fact178, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact157) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact179) (dec_false fact178) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact184, fact185⟩, realises145⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact187, fact188, fact189, fact190, fact193, fact192, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact215, fact214, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact193) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact215) (dec_false fact214) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact220, fact221⟩, realises146⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact222, fact223, fact224, fact225, fact228, fact227, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact250, fact249, fact251, fact252, fact253, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact228) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact250) (dec_false fact249) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact255, fact256⟩, realises147⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact257, fact258, fact259, fact260, fact263, fact262, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact263) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact289, fact290⟩, realises148⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact291, fact292, fact293, fact294, fact297, fact296, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact297) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321) (dec_true fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact323, fact324⟩, realises149⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact354, fact355, fact356, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_true fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact361, fact362⟩, realises151⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact392, fact395, fact396, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact392) (dec_true fact395) (dec_true fact396) (dec_true fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact400, fact401⟩, realises152⟩
-- 1110000000000001110000000000111: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × unitInterval)) ∧ (LocallyConnectedSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallySeparatedSpace (Circle × unitInterval))) ∧ (¬(ZeroDimensionalSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × unitInterval))) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval))) ∧ (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (CompactSpace (Circle × unitInterval)) ∧ (LocallyCompactSpace (Circle × unitInterval)) ∧ (SigmaCompactSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval)) := ⟨fact402, fact403, fact404, fact405, fact406, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact429, fact430, fact431, fact432, fact433, fact434, fact436, fact437, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  Core.mk_realises 1879277575 (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_true fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact436) (dec_true fact437) (dec_true fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, ⟨fact427, fact428⟩, realises191⟩
-- 0000010000011000000100000000000: sum(clopen-dispersion-tree, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (¬(PreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact442, fact443, fact451, fact452, fact453, fact455, fact458, fact460, fact464, fact466, fact468, fact470, fact472, fact473, fact474, fact476, fact479, fact483, fact484, fact485, fact487, fact488, fact494, fact495, fact496, fact500, fact499, fact501, fact502, fact503, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (530464 : Nat).testBit i.val) :=
  Core.mk_realises 530464 (dec_false fact442) (dec_false fact443) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact455) (dec_false fact458) (dec_false fact460) (dec_false fact464) (dec_false fact466) (dec_false fact468) (dec_true fact470) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact479) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact487) (dec_false fact488) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact500) (dec_false fact499) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact505, fact506⟩, realises204⟩
-- 0000000000000001110011010000111: product(cantor-set, circle-cross-rp3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(PreconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)), @OrderTopology ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) := ⟨fact509, fact510, fact511, fact514, fact515, fact517, fact519, fact521, fact523, fact524, fact525, fact527, fact539, fact540, fact541, fact543, fact546, fact548, fact552, fact553, fact557, fact559, fact575, fact577, fact578, fact580, fact584, fact586, fact589, fact593, fact601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)) = (fun i ↦ (1890811904 : Nat).testBit i.val) :=
  Core.mk_realises 1890811904 (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact514) (dec_false fact515) (dec_false fact517) (dec_false fact519) (dec_false fact521) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact527) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact543) (dec_true fact546) (dec_true fact548) (dec_false fact552) (dec_false fact553) (dec_true fact557) (dec_true fact559) (dec_false fact575) (dec_true fact577) (dec_false fact578) (dec_false fact580) (dec_false fact584) (dec_false fact586) (dec_true fact589) (dec_true fact593) (dec_true fact601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1890811904 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)), inferInstance, ⟨fact604, fact606⟩, realises240⟩
-- 0000000000000001110011010001111: product(cantor-set, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness241 : (¬(PreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (Circle)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (Circle)))) ∧ (CompactSpace ((ℕ → Bool) × (Circle))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (Circle))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (Circle)), @OrderTopology ((ℕ → Bool) × (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (Circle))) := ⟨fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises241 : Core.studyRow ((ℕ → Bool) × (Circle)) = (fun i ↦ (2025029632 : Nat).testBit i.val) :=
  Core.mk_realises 2025029632 (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_true fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_true fact628) (dec_false fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_true fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2025029632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle)), inferInstance, ⟨fact643, fact644⟩, realises241⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
