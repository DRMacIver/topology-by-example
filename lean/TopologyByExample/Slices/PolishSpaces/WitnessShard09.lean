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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesCore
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev sp0 := (ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp1 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := (ℕ → Bool) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp4 := (ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))
private noncomputable abbrev sp5 := ((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp6 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty ℝ := by
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℝ × ℝ) := by
  have h4 : Nonempty ℝ := condition0
  let : Nonempty ℝ := h4
  have h5 : Nonempty ℝ := condition0
  let : Nonempty ℝ := h5
  have h2 : Nonempty (ℝ × ℝ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (ℕ → ℕ) := by
  have h7 : Nonempty (ℕ → ℕ) := inferInstance
  exact h7
private theorem fact3 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h6 : Nonempty (ℝ × ℝ) := condition1
  have _h8 : Nonempty (ℕ → ℕ) := condition2
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h11 : Nonempty (ℝ × ℝ) := condition1
  have _h12 : Nonempty (ℕ → ℕ) := condition2
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact5 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact394 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact421 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact416 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact11 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact424 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact440 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact52 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact14 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact31 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact403 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact18 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact19 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact20 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact53 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared01.fact259 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared01.fact244 Shared02.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h51 : Nonempty (ℝ × ℝ) := condition1
  have _h52 : Nonempty (ℕ → ℕ) := condition2
  propLogic241 _ _ _ Shared01.fact250 Shared02.fact48 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic36 _ _ _ Shared02.fact379 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact27 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact28 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared01.fact267 Shared02.fact28 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact388 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h67 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
  have h62 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) fact28 fact29 h67
  exact h62
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared02.fact385 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact32 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared02.fact390 Shared02.fact36 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact33 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared02.fact383 Shared02.fact25 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact34 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared02.fact433 Shared02.fact56 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared02.fact377 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact36 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared02.fact409 Shared02.fact19 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty (ℕ → Bool) := by
  have h82 : Nonempty (ℕ → Bool) := inferInstance
  exact h82
private theorem fact38 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h81 : Nonempty (ℝ × ℝ) := condition1
  have _h83 : Nonempty (ℕ → Bool) := condition37
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h86 : Nonempty (ℝ × ℝ) := condition1
  have _h87 : Nonempty (ℕ → Bool) := condition37
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact40 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact41 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic2 _ _ Shared02.fact395 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact42 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact43 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic37 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared01.fact244 Shared03.fact67 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h102 : Nonempty (ℝ × ℝ) := condition1
  have _h103 : Nonempty (ℕ → Bool) := condition37
  propLogic241 _ _ _ Shared01.fact250 Shared03.fact82 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact49 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact50 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h112 : Nonempty (ℕ → Bool) := condition37
  propLogic171 _ _ _ _ _ Shared01.fact227 Shared01.fact245 Shared03.fact44 Shared02.fact374 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := by
  have h116 : Nonempty (ℝ × ℝ) := condition1
  let : Nonempty (ℝ × ℝ) := h116
  have h115 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  exact h115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty Bool := by
  have h119 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h119
  have h118 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h119
    exact (inferInstance))
  exact h118
private theorem fact53 : ¬(PreconnectedSpace (sp5)) :=
  have _h117 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition51
  have _h120 : Nonempty Bool := condition52
  propLogic54 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact54 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h123 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition51
  have _h124 : Nonempty Bool := condition52
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact55 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact5 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact57 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic61 _ _ _ fact7 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact59 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact60 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact61 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic61 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ fact12 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact63 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic61 _ _ _ fact13 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact64 : ¬(DiscreteTopology (sp5)) :=
  propLogic61 _ _ _ fact14 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic61 _ _ _ fact15 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact66 : ¬(ContractibleSpace (sp5)) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact67 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact68 : ¬(CompactSpace (sp5)) :=
  propLogic61 _ _ _ fact18 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact69 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic61 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact70 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic61 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic63 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact72 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic105 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h163 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition51
  have _h164 : Nonempty Bool := condition52
  propLogic152 _ _ _ fact5 Shared02.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact75 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic5 _ _ _ fact25 Shared03.fact85 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic123 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact78 : SecondCountableTopology (sp5) :=
  propLogic60 _ _ _ fact28 Shared03.fact56 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic61 _ _ _ fact29 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h179 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h174 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact78 fact79 h179
  exact h174
private theorem fact81 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic61 _ _ _ fact31 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact82 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact32 Shared02.fact107 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact83 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact33 Shared02.fact105 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact84 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact34 Shared02.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic60 _ _ _ fact35 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic60 _ _ _ fact36 Shared03.fact94 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact87 : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h193 : Nonempty Bool := condition52
  have _h194 : Nonempty (ℝ × ℝ) := condition1
  propLogic61 _ _ _ Shared03.fact48 («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h197 : Nonempty Bool := condition52
  have _h198 : Nonempty (ℝ × ℝ) := condition1
  propLogic61 _ _ _ Shared03.fact50 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact89 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared02.fact117 Shared01.fact250 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact90 : ¬(Subsingleton (ℝ × ℝ)) :=
  propLogic2 _ _ Shared01.fact236 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × ℝ)))
private theorem fact91 : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic120 _ _ _ Shared03.fact47 fact90 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact92 : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h209 : Nonempty Bool := condition52
  have _h210 : Nonempty (ℝ × ℝ) := condition1
  propLogic63 _ _ _ Shared02.fact421 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact94 : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h213 : Nonempty Bool := condition52
  have _h214 : Nonempty (ℝ × ℝ) := condition1
  propLogic63 _ _ _ Shared02.fact416 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact95 : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h217 : Nonempty Bool := condition52
  have _h218 : Nonempty (ℝ × ℝ) := condition1
  propLogic63 _ _ _ Shared02.fact424 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact96 : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have _h221 : Nonempty Bool := condition52
  have _h222 : Nonempty (ℝ × ℝ) := condition1
  propLogic63 _ _ _ Shared02.fact440 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have _h225 : Nonempty Bool := condition52
  have _h226 : Nonempty (ℝ × ℝ) := condition1
  propLogic63 _ _ _ Shared01.fact266 («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact98 : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have _h229 : Nonempty Bool := condition52
  propLogic39 _ _ Shared01.fact236 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact99 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have _h232 : Nonempty Bool := condition52
  have _h233 : Nonempty (ℝ × ℝ) := condition1
  propLogic123 _ _ _ Shared02.fact403 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact100 : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared02.fact129 Shared02.fact413 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact101 : RegularSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact90 Shared02.fact429 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact102 : T1Space (ℝ × ℝ) :=
  propLogic84 _ _ Shared03.fact375 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact103 : T1Space ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact60 fact102 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact104 : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
  have _h245 : Nonempty Bool := condition52
  have _h246 : Nonempty (ℝ × ℝ) := condition1
  propLogic123 _ _ _ Shared02.fact385 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact105 : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  propLogic113 _ _ _ _ _ fact100 fact101 fact103 fact104 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact106 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic61 _ _ _ Shared02.fact101 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact107 : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogic121 _ _ _ Shared03.fact74 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact108 : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have _h254 : Nonempty Bool := condition52
  have _h255 : Nonempty (ℝ × ℝ) := condition1
  propLogic63 _ _ _ Shared02.fact374 («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact109 : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact80 Shared02.fact399 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact110 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic62 _ _ _ Shared02.fact122 Shared01.fact259 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact111 : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic63 _ _ _ Shared01.fact244 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact112 : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact64 Shared01.fact245 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact113 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
private theorem fact114 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
private theorem fact115 : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact63 fact114 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact116 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic259 _ _ _ _ _ Shared03.fact38 Shared02.fact379 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact117 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact62 fact113 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact118 : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
  have _h274 : Nonempty Bool := condition52
  have _h275 : Nonempty (ℝ × ℝ) := condition1
  propLogic121 _ _ _ Shared02.fact126 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact119 : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact56 Shared01.fact267 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact120 : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
  have _h281 : Nonempty Bool := condition52
  have _h282 : Nonempty (ℝ × ℝ) := condition1
  propLogic123 _ _ _ Shared02.fact388 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h284 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h277 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) fact119 fact120 h284
  exact h277
private theorem fact122 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic260 _ _ _ _ _ _ _ _ Shared03.fact38 Shared02.fact390 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact123 : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared02.fact105 Shared02.fact383 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact124 : NormalSpace ((Bool) × (ℝ × ℝ)) :=
  have _h291 : Nonempty Bool := condition52
  propLogic216 _ _ _ Shared03.fact38 Shared02.fact432 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact125 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic24 _ _ _ fact124 fact122 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact126 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact39 Shared02.fact377 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact127 : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic5 _ _ _ Shared03.fact94 Shared02.fact409 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact128 : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic84 _ _ Shared03.fact353 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact129 : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  propLogic187 _ _ Shared03.fact357 Shared03.fact357 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic2 _ _ Shared02.fact394 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × ℝ)))
private theorem fact131 : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem fact132 : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic87 _ _ Shared03.fact355 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h307 : (SecondCountableTopology (ℝ × ℝ)) → (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : SecondCountableTopology (ℝ × ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
  have h306 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (SecondCountableTopology (ℝ × ℝ)) Shared01.fact267 Shared02.fact388 h307
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h310 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h310
private theorem fact135 : ¬(PreconnectedSpace (sp0)) :=
  have _h309 : Nonempty (ℕ → Bool) := condition37
  have _h311 : Nonempty TopologyByExample.OpenRigidDendrite := condition134
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact136 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h314 : Nonempty (ℕ → Bool) := condition37
  have _h315 : Nonempty TopologyByExample.OpenRigidDendrite := condition134
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact137 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact138 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact139 : T1Space (sp0) :=
  propLogic53 _ _ _ Shared03.fact61 Shared00.fact197 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact214 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact141 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic13 _ _ _ fact139 fact140 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp0)))
private theorem fact142 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact218 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact143 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact219 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact144 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact221 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact146 : ¬(DiscreteTopology (sp0)) :=
  propLogic42 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact147 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact215 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact148 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic53 _ _ _ Shared03.fact76 Shared00.fact198 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact149 : ¬(ContractibleSpace (sp0)) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact150 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact151 : ¬(CompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact184 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact152 : LocallyCompactSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact81 Shared00.fact191 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact153 : SigmaCompactSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact96 Shared00.fact193 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic43 _ _ _ Shared03.fact67 Shared00.fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h357 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h357
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h356 : Nonempty (ℕ → Bool) := condition37
  have _h358 : Nontrivial TopologyByExample.OpenRigidDendrite := condition156
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact100 Shared00.fact188 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact159 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic261 _ _ _ _ Shared00.fact182 Shared00.fact217 Shared00.fact208 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h365 : Nonempty (ℕ → Bool) := condition37
  have _h366 : Nontrivial TopologyByExample.OpenRigidDendrite := condition156
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact95 Shared00.fact217 Shared03.fact100 Shared00.fact188 fact159 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact162 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact163 : SecondCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared03.fact57 Shared00.fact189 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact164 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic37 _ _ _ Shared00.fact202 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h377 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h372 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact163 fact164 h377
  exact h372
private theorem fact166 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact72 Shared00.fact199 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact167 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact73 Shared00.fact200 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact168 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact71 Shared00.fact201 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact169 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact106 Shared00.fact220 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact170 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact40 Shared00.fact185 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact171 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact95 Shared00.fact217 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact172 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic262 _ _ _ _ Shared00.fact192 Shared00.fact196 Shared00.fact208 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact173 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact174 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ Shared00.fact182 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact175 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ _ fact174 Shared00.fact205 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact177 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic263 _ _ _ Shared00.fact182 Shared00.fact208 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact178 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ _ fact177 Shared00.fact208 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty Unit := by
  have h405 : Nonempty Unit := inferInstance
  exact h405
private theorem fact180 : ¬(PreconnectedSpace (sp1)) :=
  have _h406 : Nonempty Unit := condition179
  have _h407 : Nonempty TopologyByExample.OpenRigidDendrite := condition134
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact181 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h410 : Nonempty Unit := condition179
  have _h411 : Nonempty TopologyByExample.OpenRigidDendrite := condition134
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact182 : LocallyConnectedSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact152 Shared00.fact210 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact183 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact184 : T1Space (sp1) :=
  propLogic53 _ _ _ Shared02.fact161 Shared00.fact197 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact185 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact214 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact186 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic13 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact187 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact218 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact188 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact219 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact189 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact221 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact190 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact216 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact191 : ¬(DiscreteTopology (sp1)) :=
  propLogic37 _ _ _ Shared00.fact204 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact192 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact215 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact193 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic53 _ _ _ Shared02.fact148 Shared00.fact198 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact194 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact195 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact196 : ¬(CompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared00.fact184 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact197 : LocallyCompactSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact151 Shared00.fact191 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact198 : SigmaCompactSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact160 Shared00.fact193 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact199 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic42 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact200 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic204 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact201 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h452 : Nonempty Unit := condition179
  have _h453 : Nontrivial TopologyByExample.OpenRigidDendrite := condition156
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 Shared00.fact188 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact202 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact203 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h458 : Nonempty Unit := condition179
  have _h459 : Nontrivial TopologyByExample.OpenRigidDendrite := condition156
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact159 Shared00.fact217 Shared02.fact162 Shared00.fact188 fact159 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact204 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact205 : TopologyByExample.RigidSpace (sp1) :=
  have _h464 : Nonempty Unit := condition179
  have _h465 : Nontrivial TopologyByExample.OpenRigidDendrite := condition156
  propLogic264 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 Shared00.fact188 Shared02.fact156 Shared00.fact182 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact206 : SecondCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared02.fact158 Shared00.fact189 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact207 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic37 _ _ _ Shared00.fact202 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h472 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h467 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact206 fact207 h472
  exact h467
private theorem fact209 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact146 Shared00.fact199 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact210 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact147 Shared00.fact200 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact211 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact144 Shared00.fact201 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact212 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact163 Shared00.fact220 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact213 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact142 Shared00.fact185 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact214 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact159 Shared00.fact217 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty TopologyByExample.MetricFan := by
  have h487 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h487
private theorem fact216 : ¬(PreconnectedSpace (sp2)) :=
  have _h486 : Nonempty (ℕ → Bool) := condition37
  have _h488 : Nonempty TopologyByExample.MetricFan := condition215
  propLogic42 _ _ _ Shared03.fact49 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact217 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h491 : Nonempty (ℕ → Bool) := condition37
  have _h492 : Nonempty TopologyByExample.MetricFan := condition215
  propLogic42 _ _ _ Shared03.fact51 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact218 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact98 Shared01.fact155 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact219 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact220 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared03.fact292 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact221 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic19 _ _ _ Shared03.fact311 fact220 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact222 : TotallySeparatedSpace (sp2) :=
  propLogic36 _ _ _ Shared03.fact105 fact221 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact223 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ Shared03.fact330 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact224 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic36 _ _ _ Shared03.fact88 fact223 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact225 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  have _h509 : Nonempty (ℕ → Bool) := condition37
  have _h510 : Nonempty TopologyByExample.MetricFan := condition215
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared03.fact296 Shared03.fact330 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact226 : ¬(ContractibleSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact52 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact227 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic38 _ _ _ Shared03.fact75 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact228 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h518 : Nonempty (ℕ → Bool) := condition37
  have _h519 : Nonempty TopologyByExample.MetricFan := condition215
  propLogic37 _ _ _ Shared03.fact287 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact229 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic124 _ _ _ fact228 Shared03.fact324 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact230 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact231 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact232 : T1Space (sp2) :=
  propLogic36 _ _ _ Shared03.fact61 Shared03.fact329 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h529 : (ZeroDimensionalSpace (sp2)) → (SecondCountableTopology (sp2)) → (T1Space (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp2
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp2) := h1
      let : SecondCountableTopology (sp2) := h2
      let : T1Space (sp2) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)
    have h526 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic57 (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) (T1Space (sp2)) (ZeroDimensionalSpace (sp2)) Shared03.fact312 Shared03.fact301 fact232 h529
    exact h526
private theorem fact234 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic57 _ _ _ _ Shared03.fact312 Shared03.fact301 fact232 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp2)))
private theorem fact235 : ¬(PreconnectedSpace (sp3)) :=
  have _h533 : Nonempty (ℕ → Bool) := condition37
  have _h534 : Nonempty TopologyByExample.MetricFan := condition215
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact236 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h537 : Nonempty (ℕ → Bool) := condition37
  have _h538 : Nonempty TopologyByExample.MetricFan := condition215
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact237 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact238 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact239 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact240 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact102 Shared03.fact332 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact241 : TotallyDisconnectedSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact100 Shared03.fact330 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact242 : TotallySeparatedSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact105 fact221 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact243 : ZeroDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact54 Shared03.fact311 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact245 : ¬(DiscreteTopology (sp3)) :=
  propLogic42 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact246 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact88 fact223 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact247 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic53 _ _ _ Shared03.fact76 Shared01.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact248 : ¬(ContractibleSpace (sp3)) :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact249 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact250 : ¬(CompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact288 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact251 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact304 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact252 : SigmaCompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact96 Shared03.fact297 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact253 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact254 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic56 _ _ _ Shared01.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact66 Shared01.fact145 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact257 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic151 _ _ _ _ _ _ _ Shared03.fact57 Shared03.fact300 Shared03.fact292 Shared01.fact136 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact258 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact259 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact260 : SecondCountableTopology (sp3) :=
  propLogic53 _ _ _ Shared03.fact57 Shared03.fact300 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact261 : T1Space (sp3) :=
  propLogic53 _ _ _ Shared03.fact61 Shared03.fact329 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h591 : (ZeroDimensionalSpace (sp3)) → (SecondCountableTopology (sp3)) → (T1Space (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp3
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp3) := h1
      let : SecondCountableTopology (sp3) := h2
      let : T1Space (sp3) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)
    have h586 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic57 (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) (T1Space (sp3)) (ZeroDimensionalSpace (sp3)) fact243 fact260 fact261 h591
    exact h586
private theorem fact263 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic53 _ _ _ Shared03.fact70 Shared01.fact141 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact264 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact72 Shared01.fact135 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact265 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact73 Shared01.fact142 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact266 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact71 Shared03.fact307 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact267 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact106 Shared01.fact158 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact40 Shared03.fact294 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact269 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact95 Shared03.fact327 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact270 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared03.fact293 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact271 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic220 _ _ _ _ fact270 Shared03.fact292 Shared03.fact288 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact272 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic2 _ _ Shared03.fact288 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact273 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic265 _ _ _ _ fact271 Shared03.fact292 fact272 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact274 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic3 _ _ Shared01.fact150 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact275 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact276 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact277 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact278 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact279 : PreconnectedSpace Unit :=
  propLogic1 _ _ Shared02.fact137 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact280 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact281 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact282 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic1 _ _ Shared02.fact140 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact283 : TopologyByExample.HasDispersionPoint Unit :=
  have _h627 : Nonempty Unit := condition179
  propLogic1 _ _ Shared02.fact140 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact284 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic23 _ _ _ fact282 Shared02.fact153 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Unit)))
private theorem fact285 : ZeroDimensionalSpace Unit :=
  propLogic0 _ _ Shared02.fact141 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact286 : T0Space Unit :=
  propLogic0 _ _ Shared02.fact156 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
private theorem fact287 : TotallySeparatedSpace Unit :=
  propLogic19 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact288 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared02.fact141 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact289 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact290 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact291 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h644 : (DiscreteTopology Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : DiscreteTopology Unit := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h643 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic0 (DiscreteTopology Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) Shared02.fact141 h644
    exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition293 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := by
  have h648 : Nonempty Unit := condition179
  let : Nonempty Unit := h648
  have h647 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := inferInstance
  exact h647
private theorem fact294 : ¬(PreconnectedSpace (sp4)) :=
  have _h646 : Nonempty ℝ := condition0
  have _h649 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition293
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact295 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h652 : Nonempty ℝ := condition0
  have _h653 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition293
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact296 : ¬(LocallyConnectedSpace ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogic37 _ _ _ Shared02.fact347 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact297 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic157 _ _ _ fact296 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact298 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact299 : T1Space ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact161 Shared02.fact334 («conditional_rule.sum-t1» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact300 : T1Space (sp4) :=
  propLogic156 _ _ _ Shared03.fact375 fact299 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact301 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact302 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic13 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact303 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact377 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact304 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact381 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact306 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact307 : ¬(DiscreteTopology (sp4)) :=
  propLogic155 _ _ _ Shared03.fact358 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact308 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact368 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact309 : TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact148 Shared02.fact325 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact310 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic156 _ _ _ Shared03.fact348 fact309 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact311 : ¬(ContractibleSpace (sp4)) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact312 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact313 : ¬(CompactSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact335 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact314 : LocallyCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact151 Shared02.fact343 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact315 : LocallyCompactSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact392 fact314 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact316 : SigmaCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact160 Shared02.fact357 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact317 : SigmaCompactSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact397 fact316 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic155 _ _ _ Shared03.fact366 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact319 : TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic56 _ _ _ Shared01.fact195 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact320 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic158 _ _ _ fact319 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact321 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h706 : Nonempty ℝ := condition0
  have _h707 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition293
  propLogic241 _ _ _ Shared03.fact364 fact296 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact322 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact323 : SecondCountableTopology ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact158 Shared02.fact332 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact324 : TopologyByExample.ScatteredSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ fact288 Shared02.fact345 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact325 : ¬(DiscreteTopology ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogic37 _ _ _ Shared02.fact318 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact326 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic151 _ _ _ _ _ _ _ Shared03.fact370 fact323 fact324 fact325 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact327 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic160 _ _ _ Shared03.fact394 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact329 : CompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact139 Shared02.fact307 («conditional_rule.sum-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact330 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h726 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition293
  propLogic171 _ _ _ _ _ Shared03.fact354 Shared03.fact352 fact329 Shared03.fact335 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact331 : TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact138 Shared02.fact305 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact332 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic156 _ _ _ Shared03.fact340 fact331 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact333 : TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact146 Shared02.fact316 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact334 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact343 fact333 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact335 : TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact147 Shared02.fact322 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact346 fact335 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact144 Shared02.fact312 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact338 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact341 fact337 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact339 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact163 Shared02.fact370 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact340 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact384 fact339 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact341 : TopologicalSpace.IsCompletelyMetrizableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact142 Shared02.fact309 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact342 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact337 fact341 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact343 : TopologicalSpace.SeparableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic53 _ _ _ Shared02.fact159 Shared02.fact355 («conditional_rule.sum-separable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact344 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic156 _ _ _ Shared03.fact371 fact343 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition345 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := by
  have h759 : Nonempty (ℕ → Bool) := condition37
  let : Nonempty (ℕ → Bool) := h759
  have h758 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := inferInstance
  exact h758
private theorem fact346 : ¬(PreconnectedSpace (sp6)) :=
  have _h757 : Nonempty ℝ := condition0
  have _h760 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition345
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact347 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h763 : Nonempty ℝ := condition0
  have _h764 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition345
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact348 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Unit))) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact349 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic157 _ _ _ fact348 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact350 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact351 : T1Space ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact61 Shared02.fact161 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact352 : T1Space (sp6) :=
  propLogic156 _ _ _ Shared03.fact375 fact351 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact353 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact354 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic13 _ _ _ fact352 fact353 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact355 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact377 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact356 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact381 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact358 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact359 : ¬(DiscreteTopology (sp6)) :=
  propLogic155 _ _ _ Shared03.fact358 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact360 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact368 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact361 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact76 Shared02.fact148 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact362 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic156 _ _ _ Shared03.fact348 fact361 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact363 : ¬(ContractibleSpace (sp6)) :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact364 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact365 : ¬(CompactSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact335 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact366 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact81 Shared02.fact151 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact367 : LocallyCompactSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact392 fact366 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact368 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact96 Shared02.fact160 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact369 : SigmaCompactSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact397 fact368 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic155 _ _ _ Shared03.fact366 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact371 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic56 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact372 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic158 _ _ _ fact371 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact373 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h817 : Nonempty ℝ := condition0
  have _h818 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition345
  propLogic241 _ _ _ Shared03.fact364 fact348 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact374 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact375 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic36 _ _ _ Shared03.fact69 Shared02.fact143 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact376 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic19 _ _ _ Shared03.fact391 fact375 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact377 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact374 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact378 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic160 _ _ _ Shared03.fact394 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact379 : CompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact44 Shared02.fact139 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact380 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h833 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition345
  propLogic171 _ _ _ _ _ Shared03.fact354 Shared03.fact352 fact379 Shared03.fact335 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact381 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact70 Shared02.fact138 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact382 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic156 _ _ _ Shared03.fact340 fact381 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact383 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact72 Shared02.fact146 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact384 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact343 fact383 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact385 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact73 Shared02.fact147 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact386 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact346 fact385 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact387 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact71 Shared02.fact144 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact388 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact341 fact387 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact389 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact106 Shared02.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact390 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact384 fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact391 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact40 Shared02.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact392 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact337 fact391 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact393 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared03.fact95 Shared02.fact159 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact394 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic156 _ _ _ Shared03.fact371 fact393 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
-- 0000000000000000000000100000111: sum(plane, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := ⟨fact3, fact4, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact30, fact29, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  Core.mk_realises 1883242496 (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact30) (dec_false fact29) (dec_false fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact35, fact36⟩, realises86⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact38, fact39, Shared02.fact401, fact40, fact41, Shared02.fact422, Shared02.fact417, Shared02.fact425, Shared02.fact441, Shared02.fact406, Shared02.fact387, Shared02.fact404, Shared02.fact395, fact42, fact43, Shared02.fact375, Shared02.fact400, Shared02.fact414, fact44, fact45, fact46, fact47, Shared02.fact380, fact48, fact49, fact50, Shared02.fact389, Shared02.fact386, Shared02.fact393, Shared02.fact384, Shared02.fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact38) (dec_false fact39) (dec_false Shared02.fact401) (dec_false fact40) (dec_false fact41) (dec_false Shared02.fact422) (dec_false Shared02.fact417) (dec_false Shared02.fact425) (dec_false Shared02.fact441) (dec_false Shared02.fact406) (dec_false Shared02.fact387) (dec_false Shared02.fact404) (dec_false Shared02.fact395) (dec_false fact42) (dec_false fact43) (dec_false Shared02.fact375) (dec_true Shared02.fact400) (dec_true Shared02.fact414) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true Shared02.fact380) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false Shared02.fact389) (dec_false Shared02.fact386) (dec_true Shared02.fact393) (dec_true Shared02.fact384) (dec_true Shared02.fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared02.fact378, Shared02.fact410⟩, realises87⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact53, fact54, fact55, fact56, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact57, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact80, fact79, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact57) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact79) (dec_false fact81) (dec_true fact82) (dec_true fact83) (dec_true fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact85, fact86⟩, realises89⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨fact87, fact88, fact89, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact105, fact106, fact107, fact108, fact109, fact100, fact110, fact111, fact112, fact115, fact116, fact117, fact118, fact121, fact120, fact104, fact122, fact123, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true fact100) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_false fact121) (dec_false fact120) (dec_false fact104) (dec_true fact122) (dec_true fact123) (dec_true fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact126, fact127⟩, realises96⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨Shared01.fact227, fact128, Shared01.fact250, fact129, fact130, Shared02.fact421, Shared02.fact416, Shared02.fact424, Shared02.fact440, Shared01.fact266, Shared01.fact236, Shared02.fact403, Shared02.fact394, fact131, fact132, Shared02.fact374, Shared02.fact399, Shared02.fact413, Shared01.fact259, Shared01.fact244, Shared01.fact245, fact114, Shared02.fact379, fact113, Shared01.fact263, fact133, Shared02.fact388, Shared02.fact385, Shared02.fact390, Shared02.fact383, Shared02.fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true Shared01.fact227) (dec_true fact128) (dec_true Shared01.fact250) (dec_false fact129) (dec_false fact130) (dec_false Shared02.fact421) (dec_false Shared02.fact416) (dec_false Shared02.fact424) (dec_false Shared02.fact440) (dec_false Shared01.fact266) (dec_false Shared01.fact236) (dec_false Shared02.fact403) (dec_false Shared02.fact394) (dec_true fact131) (dec_false fact132) (dec_false Shared02.fact374) (dec_true Shared02.fact399) (dec_true Shared02.fact413) (dec_false Shared01.fact259) (dec_false Shared01.fact244) (dec_true Shared01.fact245) (dec_true fact114) (dec_true Shared02.fact379) (dec_true fact113) (dec_false Shared01.fact263) (dec_false fact133) (dec_false Shared02.fact388) (dec_false Shared02.fact385) (dec_true Shared02.fact390) (dec_true Shared02.fact383) (dec_true Shared02.fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨Shared02.fact377, Shared02.fact409⟩, realises97⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact135, fact136, fact137, fact138, fact141, fact140, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact157, fact158, fact160, fact161, fact162, fact165, fact164, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact141) (dec_false fact140) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact164) (dec_true fact166) (dec_true fact167) (dec_true fact168) (dec_true fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact170, fact171⟩, realises113⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨Shared00.fact188, Shared00.fact187, Shared00.fact210, fact172, fact173, Shared00.fact214, Shared00.fact218, Shared00.fact219, Shared00.fact221, Shared00.fact216, Shared00.fact204, Shared00.fact215, Shared00.fact198, Shared00.fact186, Shared00.fact206, Shared00.fact184, Shared00.fact191, Shared00.fact193, Shared00.fact213, Shared00.fact209, fact175, fact176, fact159, fact178, Shared00.fact182, Shared00.fact203, Shared00.fact202, Shared00.fact199, Shared00.fact200, Shared00.fact201, Shared00.fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true Shared00.fact188) (dec_true Shared00.fact187) (dec_true Shared00.fact210) (dec_false fact172) (dec_false fact173) (dec_false Shared00.fact214) (dec_false Shared00.fact218) (dec_false Shared00.fact219) (dec_false Shared00.fact221) (dec_false Shared00.fact216) (dec_false Shared00.fact204) (dec_false Shared00.fact215) (dec_true Shared00.fact198) (dec_true Shared00.fact186) (dec_false Shared00.fact206) (dec_false Shared00.fact184) (dec_true Shared00.fact191) (dec_true Shared00.fact193) (dec_false Shared00.fact213) (dec_false Shared00.fact209) (dec_false fact175) (dec_false fact176) (dec_false fact159) (dec_false fact178) (dec_true Shared00.fact182) (dec_false Shared00.fact203) (dec_false Shared00.fact202) (dec_true Shared00.fact199) (dec_true Shared00.fact200) (dec_true Shared00.fact201) (dec_true Shared00.fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨Shared00.fact185, Shared00.fact217⟩, realises154⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact180, fact181, fact182, fact183, fact186, fact185, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact208, fact207, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact186) (dec_false fact185) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact208) (dec_false fact207) (dec_true fact209) (dec_true fact210) (dec_true fact211) (dec_true fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact213, fact214⟩, realises156⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact216, fact217, Shared03.fact317, fact218, fact219, Shared03.fact333, Shared03.fact331, fact222, Shared03.fact312, Shared03.fact326, Shared03.fact314, fact224, fact225, fact226, fact227, Shared03.fact290, Shared03.fact305, Shared03.fact298, Shared03.fact324, Shared03.fact316, fact229, fact230, Shared03.fact306, fact231, Shared03.fact325, fact233, fact234, Shared03.fact313, Shared03.fact315, Shared03.fact308, Shared03.fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact216) (dec_false fact217) (dec_false Shared03.fact317) (dec_false fact218) (dec_false fact219) (dec_true Shared03.fact333) (dec_true Shared03.fact331) (dec_true fact222) (dec_true Shared03.fact312) (dec_false Shared03.fact326) (dec_false Shared03.fact314) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false Shared03.fact290) (dec_false Shared03.fact305) (dec_true Shared03.fact298) (dec_false Shared03.fact324) (dec_false Shared03.fact316) (dec_false fact229) (dec_false fact230) (dec_false Shared03.fact306) (dec_false fact231) (dec_false Shared03.fact325) (dec_true fact233) (dec_true fact234) (dec_true Shared03.fact313) (dec_true Shared03.fact315) (dec_true Shared03.fact308) (dec_true Shared03.fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared03.fact295, Shared03.fact328⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact268, fact269⟩, realises167⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨Shared01.fact130, Shared01.fact150, Shared01.fact148, fact273, fact271, Shared03.fact332, Shared03.fact330, fact221, Shared03.fact311, Shared03.fact292, Shared01.fact136, fact223, Shared01.fact144, fact274, Shared01.fact143, Shared03.fact288, Shared03.fact304, Shared03.fact297, Shared03.fact323, Shared01.fact145, fact275, fact276, fact277, fact278, Shared01.fact152, Shared01.fact147, Shared01.fact141, Shared01.fact135, Shared01.fact142, Shared03.fact307, Shared01.fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false Shared01.fact130) (dec_false Shared01.fact150) (dec_false Shared01.fact148) (dec_false fact273) (dec_false fact271) (dec_true Shared03.fact332) (dec_true Shared03.fact330) (dec_true fact221) (dec_true Shared03.fact311) (dec_true Shared03.fact292) (dec_false Shared01.fact136) (dec_true fact223) (dec_true Shared01.fact144) (dec_false fact274) (dec_false Shared01.fact143) (dec_false Shared03.fact288) (dec_false Shared03.fact304) (dec_true Shared03.fact297) (dec_false Shared03.fact323) (dec_true Shared01.fact145) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false Shared01.fact152) (dec_true Shared01.fact147) (dec_true Shared01.fact141) (dec_true Shared01.fact135) (dec_true Shared01.fact142) (dec_true Shared03.fact307) (dec_true Shared01.fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared03.fact294, Shared03.fact327⟩, realises168⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact279, fact281, Shared02.fact152, fact282, fact283, fact284, Shared02.fact162, fact287, fact285, fact288, Shared02.fact141, Shared02.fact157, Shared02.fact148, fact280, Shared02.fact137, Shared02.fact139, Shared02.fact151, Shared02.fact160, Shared02.fact155, Shared02.fact150, fact291, fact290, Shared02.fact143, fact289, Shared02.fact156, fact292, Shared02.fact138, Shared02.fact146, Shared02.fact147, Shared02.fact144, Shared02.fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact279) (dec_true fact281) (dec_true Shared02.fact152) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true Shared02.fact162) (dec_true fact287) (dec_true fact285) (dec_true fact288) (dec_true Shared02.fact141) (dec_true Shared02.fact157) (dec_true Shared02.fact148) (dec_true fact280) (dec_true Shared02.fact137) (dec_true Shared02.fact139) (dec_true Shared02.fact151) (dec_true Shared02.fact160) (dec_false Shared02.fact155) (dec_true Shared02.fact150) (dec_true fact291) (dec_true fact290) (dec_true Shared02.fact143) (dec_true fact289) (dec_true Shared02.fact156) (dec_true fact292) (dec_true Shared02.fact138) (dec_true Shared02.fact146) (dec_true Shared02.fact147) (dec_true Shared02.fact144) (dec_true Shared02.fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared02.fact142, Shared02.fact159⟩, realises190⟩
-- 0000000000001000110100000011111: sum(real-line, sum(one-point-space, one-point-compactification(discrete-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (¬(PreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), @OrderTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) := ⟨fact294, fact295, fact297, fact298, fact302, fact301, fact303, fact304, fact305, fact306, fact307, fact308, fact310, fact311, fact312, fact313, fact315, fact317, fact318, fact320, fact321, fact322, fact326, fact327, fact328, fact330, fact332, fact334, fact336, fact338, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  Core.mk_realises 2081099776 (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact302) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact315) (dec_true fact317) (dec_false fact318) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact330) (dec_true fact332) (dec_true fact334) (dec_true fact336) (dec_true fact338) (dec_true fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), inferInstance, ⟨fact342, fact344⟩, realises214⟩
-- 0000000000001000110100100011111: sum(real-line, sum(cantor-set, one-point-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) := ⟨fact346, fact347, fact349, fact350, fact354, fact353, fact355, fact356, fact357, fact358, fact359, fact360, fact362, fact363, fact364, fact365, fact367, fact369, fact370, fact372, fact373, fact374, fact376, fact377, fact378, fact380, fact382, fact384, fact386, fact388, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  Core.mk_realises 2085294080 (dec_false fact346) (dec_false fact347) (dec_false fact349) (dec_false fact350) (dec_false fact354) (dec_false fact353) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact367) (dec_true fact369) (dec_false fact370) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact380) (dec_true fact382) (dec_true fact384) (dec_true fact386) (dec_true fact388) (dec_true fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), inferInstance, ⟨fact392, fact394⟩, realises215⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
