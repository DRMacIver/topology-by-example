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
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.ManifoldArcs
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp1 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp2 := (OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp3 := TopologyByExample.PolishLineGap.Space ⊕ unitInterval
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp5 := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev sp6 := TopologyByExample.PolishLineGap.Space ⊕ Unit
private noncomputable abbrev sp7 := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev sp8 := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev sp9 := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp10 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp11 := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → Bool) := by
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := by
  have h4 : Nonempty (ℕ → Bool) := condition0
  let : Nonempty (ℕ → Bool) := h4
  have h2 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty Bool := by
  have h7 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h7
  have h6 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h7
    exact (inferInstance))
  exact h6
private theorem fact3 : ¬(PreconnectedSpace (sp11)) :=
  have _h5 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition1
  have _h8 : Nonempty Bool := condition2
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h11 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition1
  have _h12 : Nonempty Bool := condition2
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact5 : ¬(LocallyConnectedSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact494 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  propLogic81 _ _ _ Shared02.fact491 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp11)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact507 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact505 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact509 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact513 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact497 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact14 : ¬(DiscreteTopology (sp11)) :=
  propLogic81 _ _ _ Shared02.fact486 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact496 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact16 : ¬(ContractibleSpace (sp11)) :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact18 : ¬(CompactSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact474 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact19 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact493 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact20 : ¬(SigmaCompactSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact503 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic83 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact22 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic105 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h51 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition1
  have _h52 : Nonempty Bool := condition2
  propLogic162 _ _ _ Shared02.fact494 Shared02.fact536 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace (sp11) :=
  propLogic9 _ _ _ Shared02.fact480 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic132 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact28 : SecondCountableTopology (sp11) :=
  propLogic79 _ _ _ Shared02.fact499 Shared03.fact251 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic81 _ _ _ Shared02.fact488 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h67 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h62 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact28 fact29 h67
  exact h62
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact485 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact489 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact482 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact511 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic79 _ _ _ Shared02.fact476 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact36 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic79 _ _ _ Shared02.fact501 Shared03.fact252 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty (ℕ → ℝ) := by
  have h81 : Nonempty (ℕ → ℝ) := inferInstance
  exact h81
private theorem fact38 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h82 : Nonempty (ℕ → ℝ) := condition37
  have _h83 : Nonempty Bool := condition2
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h86 : Nonempty (ℕ → ℝ) := condition37
  have _h87 : Nonempty Bool := condition2
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact40 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared01.fact394 Shared02.fact536 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact490 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact506 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact45 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact504 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact46 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact508 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact47 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact512 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared01.fact398 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact49 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact495 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact51 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact52 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact53 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact473 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact54 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact492 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact55 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact502 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact57 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic104 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition58 : Nontrivial (ℕ → ℝ) := by
  have h126 : Nontrivial (ℕ → ℝ) := inferInstance
  exact h126
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h127 : Nontrivial (ℕ → ℝ) := condition58
  have _h128 : Nonempty Bool := condition2
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact379 Shared03.fact249 («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact61 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact479 Shared03.fact248 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact62 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact63 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic63 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact64 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) :=
  have _h139 : Nonempty Bool := condition2
  propLogic188 _ _ _ _ _ Shared01.fact379 Shared01.fact392 Shared03.fact240 Shared02.fact473 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact487 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact484 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact483 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact481 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ Shared02.fact510 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact475 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact71 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic103 _ _ _ Shared02.fact500 Shared03.fact252 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact72 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact73 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact74 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact75 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact76 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact77 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact78 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact79 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact80 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact81 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic20 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact83 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic117 _ _ _ fact78 fact82 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact84 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.RigidHilbertCube := by
  have h171 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  exact h171
private theorem fact86 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h172 : Nonempty TopologyByExample.RigidHilbertCube := condition85
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic35 _ _ _ fact75 fact86 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact88 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact89 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact90 : T0Space TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact91 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic35 _ _ _ fact90 fact88 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact92 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact93 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic291 _ _ _ _ _ fact79 fact78 fact92 fact93 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact95 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact96 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact97 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact98 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic9 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact99 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact100 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  have _h198 : Nonempty TopologyByExample.RigidHilbertCube := condition85
  propLogic25 _ _ fact97 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact101 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic33 _ _ _ _ fact73 fact101 fact86 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact103 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact104 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic12 _ _ _ fact104 fact93 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact107 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact108 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact109 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic8 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact110 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidHilbertCube) :=
  propLogic87 _ _ _ fact89 fact86 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic117 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact112 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact113 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic87 _ _ _ fact112 fact86 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h229 : (SecondCountableTopology TopologyByExample.RigidHilbertCube) → (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidHilbertCube := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
  have h226 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact109 fact114 h229
  exact h226
private theorem fact116 : NormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic8 _ _ _ fact79 fact78 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact117 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact118 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic0 _ _ _ fact116 fact117 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact119 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact120 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact121 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact122 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic62 _ _ _ _ fact109 fact121 fact117 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact123 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic9 _ _ _ fact77 fact97 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact124 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition125 : Nonempty Unit := by
  have h247 : Nonempty Unit := inferInstance
  exact h247
private theorem fact126 : ¬(PreconnectedSpace (sp5)) :=
  have _h248 : Nonempty Unit := condition125
  have _h249 : Nonempty TopologyByExample.RigidHilbertCube := condition85
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h252 : Nonempty Unit := condition125
  have _h253 : Nonempty TopologyByExample.RigidHilbertCube := condition85
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact128 : LocallyConnectedSpace (sp5) :=
  propLogic103 _ _ _ Shared00.fact278 fact76 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact129 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact130 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic69 _ _ _ fact80 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact131 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ fact87 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact133 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ fact81 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact134 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic69 _ _ _ fact88 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact91 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact136 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic69 _ _ _ fact94 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact137 : ¬(DiscreteTopology (sp5)) :=
  propLogic69 _ _ _ fact95 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact138 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic69 _ _ _ fact82 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact139 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact140 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact141 : CompactSpace (sp5) :=
  propLogic103 _ _ _ Shared00.fact265 fact79 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact142 : LocallyCompactSpace (sp5) :=
  propLogic103 _ _ _ Shared00.fact277 fact98 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact143 : SigmaCompactSpace (sp5) :=
  propLogic103 _ _ _ Shared00.fact287 fact99 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic59 _ _ _ Shared00.fact281 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact145 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic68 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition146 : Nontrivial TopologyByExample.RigidHilbertCube := by
  have h293 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  exact h293
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h292 : Nonempty Unit := condition125
  have _h294 : Nontrivial TopologyByExample.RigidHilbertCube := condition146
  propLogic268 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 fact73 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact149 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h299 : Nonempty Unit := condition125
  have _h300 : Nontrivial TopologyByExample.RigidHilbertCube := condition146
  propLogic269 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact286 fact124 Shared00.fact289 fact73 fact111 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact151 : TopologyByExample.RigidSpace (sp5) :=
  have _h305 : Nonempty Unit := condition125
  have _h306 : Nontrivial TopologyByExample.RigidHilbertCube := condition146
  propLogic282 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 fact73 Shared00.fact282 fact89 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact152 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic227 _ _ _ _ _ Shared00.fact265 fact79 fact115 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic69 _ _ _ fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact154 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic69 _ _ _ fact119 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact155 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact118 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact156 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact122 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact157 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact117 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact158 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic103 _ _ _ Shared00.fact268 fact123 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact159 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic103 _ _ _ Shared00.fact286 fact124 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty TopologyByExample.DiscreteRationalExtension := by
  have h325 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  exact h325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h327 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h327
private theorem fact162 : ¬(PreconnectedSpace (sp0)) :=
  have _h326 : Nonempty TopologyByExample.DiscreteRationalExtension := condition160
  have _h328 : Nonempty TopologyByExample.RealProjectivePlane := condition161
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact163 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h331 : Nonempty TopologyByExample.DiscreteRationalExtension := condition160
  have _h332 : Nonempty TopologyByExample.RealProjectivePlane := condition161
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact164 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact186 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact165 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact166 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
private theorem fact167 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic83 _ _ _ fact166 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact168 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact167 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact169 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
private theorem fact170 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact171 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ fact170 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact172 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact166 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact173 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ fact172 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact172 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact175 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ fact174 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact176 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
private theorem fact177 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
private theorem fact178 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact179 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem fact180 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic107 _ _ _ _ _ fact176 fact178 fact177 fact179 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ fact180 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact182 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact193 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact183 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ Shared02.fact183 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact184 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact185 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic83 _ _ _ fact184 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact186 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact187 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact188 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact189 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact190 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact191 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact192 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic189 _ _ _ Shared02.fact185 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact193 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
private theorem fact194 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition195 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h386 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h386
private theorem fact196 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h385 : Nonempty TopologyByExample.DiscreteRationalExtension := condition160
  have _h387 : Nontrivial TopologyByExample.RealProjectivePlane := condition195
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact198 fact194 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact198 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
private theorem fact199 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic31 _ _ _ fact198 fact176 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact200 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h394 : Nonempty TopologyByExample.DiscreteRationalExtension := condition160
  have _h395 : Nontrivial TopologyByExample.RealProjectivePlane := condition195
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact194 fact199 Shared02.fact198 fact194 Shared02.fact177 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact202 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic135 _ _ _ Shared02.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact203 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic8 _ _ _ fact177 fact199 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact204 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ Shared02.fact180 fact203 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact205 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact206 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic83 _ _ _ fact205 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h410 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h401 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact204 fact206 h410
  exact h401
private theorem fact208 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
private theorem fact209 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic83 _ _ _ fact208 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact210 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
private theorem fact211 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact184 fact210 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact212 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact213 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic80 _ _ _ _ fact210 fact203 fact212 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact214 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact179 fact213 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact215 : NormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic8 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact216 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic31 _ _ _ fact215 fact210 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact217 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact199 fact216 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact218 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic9 _ _ _ fact177 fact218 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact176 fact219 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact194 fact199 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nonempty ℕ := by
  have h438 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h438
  have h437 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h438
    exact (inferInstance))
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h439 : Nonempty ℕ := condition222
  let : Nonempty ℕ := h439
  have h436 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h436
private theorem fact224 : ¬(PreconnectedSpace (sp1)) :=
  have _h440 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition223
  have _h441 : Nonempty TopologyByExample.RealProjectivePlane := condition161
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact225 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h444 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition223
  have _h445 : Nonempty TopologyByExample.RealProjectivePlane := condition161
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact226 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic81 _ _ _ Shared01.fact479 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact227 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact228 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic83 _ _ _ fact166 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact229 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact230 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact170 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact231 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact172 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact232 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ _ fact174 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ fact180 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact234 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
private theorem fact235 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact236 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic78 _ _ _ fact234 fact235 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic83 _ _ _ fact236 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact238 : ¬(DiscreteTopology (sp1)) :=
  propLogic83 _ _ _ fact235 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact239 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic83 _ _ _ fact184 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact240 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact241 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact242 : ¬(CompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared01.fact442 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact243 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic31 _ _ _ fact198 fact176 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact244 : LocallyCompactSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact475 fact243 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact245 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact246 : SigmaCompactSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact488 fact245 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact247 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  have _h489 : Nonempty TopologyByExample.RealProjectivePlane := condition161
  propLogic25 _ _ fact218 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact248 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact247 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact249 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic189 _ _ _ Shared01.fact462 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact250 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h495 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition223
  have _h496 : Nontrivial TopologyByExample.RealProjectivePlane := condition195
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact489 fact194 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact251 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact252 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic218 _ _ _ _ _ _ _ Shared01.fact466 fact203 Shared01.fact484 Shared01.fact454 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact253 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact254 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
private theorem fact255 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
private theorem fact256 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic0 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact257 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact258 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic132 _ _ _ fact257 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact259 : SecondCountableTopology (sp1) :=
  propLogic79 _ _ _ Shared01.fact466 fact203 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact260 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic83 _ _ _ fact205 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h515 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h510 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact259 fact260 h515
  exact h510
private theorem fact262 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic83 _ _ _ fact208 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact263 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact457 fact210 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact264 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact450 fact213 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact500 fact216 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact448 fact219 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact267 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic79 _ _ _ Shared01.fact486 fact199 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact268 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact269 : T1Space (sp2) :=
  propLogic79 _ _ _ Shared01.fact467 fact268 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact270 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic189 _ _ _ Shared00.fact247 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact271 : ¬(DiscreteTopology (sp2)) :=
  propLogic81 _ _ _ Shared01.fact453 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact272 : ¬(Subsingleton (sp2)) :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact273 : ¬(PreconnectedSpace (sp2)) :=
  propLogic252 _ _ _ _ fact269 fact270 fact272 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp2)))
private theorem fact274 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact275 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic81 _ _ _ Shared01.fact478 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact276 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ fact170 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact277 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic0 _ _ _ fact269 fact276 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact278 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic83 _ _ _ fact166 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ fact172 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic83 _ _ _ fact174 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic83 _ _ _ fact180 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic83 _ _ _ fact236 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact284 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic83 _ _ _ fact184 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact285 : ¬(TopologyByExample.AsphericalSpace (sp2)) :=
  propLogic83 _ _ _ fact169 («conditional_rule.sum-aspherical» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact286 : ¬(ContractibleSpace (sp2)) :=
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (sp2)))
private theorem fact287 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact288 : CompactSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact445 fact176 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact289 : LocallyCompactSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact474 fact243 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact290 : SigmaCompactSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact487 fact245 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact291 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared00.fact246 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact292 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic253 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact247 fact235 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact293 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact294 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic218 _ _ _ _ _ _ _ Shared01.fact465 fact203 Shared01.fact476 Shared01.fact453 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact296 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic135 _ _ _ Shared00.fact254 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact297 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared01.fact445 fact176 fact179 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact298 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic83 _ _ _ fact205 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact299 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic83 _ _ _ fact208 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact300 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact456 fact210 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact301 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact449 fact213 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact499 fact216 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact447 fact219 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact304 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact485 fact199 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact305 : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact306 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic87 _ _ _ fact178 fact170 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact307 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact166 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact308 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact309 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
private theorem fact310 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic22 _ _ _ fact310 fact235 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact312 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact313 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact314 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h616 : Nonempty TopologyByExample.RealProjectivePlane := condition161
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic87 _ _ _ fact313 fact314 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty TopologyByExample.RigidDendrite := by
  have h621 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h621
private theorem fact317 : ¬(PreconnectedSpace (sp4)) :=
  have _h620 : Nonempty (ℕ → Bool) := condition0
  have _h622 : Nonempty TopologyByExample.RigidDendrite := condition316
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact318 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h625 : Nonempty (ℕ → Bool) := condition0
  have _h626 : Nonempty TopologyByExample.RigidDendrite := condition316
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact319 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact320 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact321 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
private theorem fact322 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
private theorem fact323 : T1Space (sp4) :=
  propLogic103 _ _ _ Shared03.fact270 fact322 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
private theorem fact325 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
private theorem fact326 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic28 _ _ _ fact324 fact325 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact327 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
private theorem fact328 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h643 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h642 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact327 fact328 h643
  exact h642
private theorem fact330 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact331 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ fact326 fact330 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact332 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact331 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact333 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact323 fact332 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact334 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
private theorem fact335 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact336 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic37 _ _ _ fact335 fact330 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact337 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact336 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact338 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact336 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact339 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ fact338 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact340 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic88 _ _ _ _ fact327 fact322 fact328 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ fact340 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact343 : ¬(DiscreteTopology (sp4)) :=
  propLogic59 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact344 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
private theorem fact345 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact346 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact347 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
private theorem fact348 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic292 _ _ _ _ _ fact345 fact347 fact322 fact340 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact349 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ fact348 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact350 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
private theorem fact351 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic103 _ _ _ Shared03.fact384 fact350 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact352 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact353 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact354 : CompactSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact241 fact344 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact355 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact356 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic9 _ _ _ fact347 fact355 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact357 : LocallyCompactSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact281 fact356 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact358 : SigmaCompactSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact296 fact345 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact360 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact330 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact361 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ _ fact335 fact322 fact360 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact362 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic72 _ _ _ Shared03.fact275 fact361 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nontrivial TopologyByExample.RigidDendrite := by
  have h702 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h702
private theorem fact364 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h701 : Nonempty (ℕ → Bool) := condition0
  have _h703 : Nontrivial TopologyByExample.RigidDendrite := condition363
  propLogic268 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact250 fact335 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact365 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact364 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact366 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact367 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
private theorem fact368 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem fact369 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ _ fact344 fact321 fact329 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact370 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic293 _ _ _ _ fact366 fact368 fact369 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact371 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h716 : Nonempty (ℕ → Bool) := condition0
  have _h717 : Nontrivial TopologyByExample.RigidDendrite := condition363
  propLogic269 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact253 fact366 Shared03.fact250 fact335 fact370 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact372 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact373 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact374 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic227 _ _ _ _ _ Shared03.fact241 fact344 fact329 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact375 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ fact328 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact376 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic85 _ _ _ _ _ fact345 fact347 fact322 fact350 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
private theorem fact377 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact374 fact376 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact378 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact379 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact380 fact378 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact380 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic80 _ _ _ _ fact378 fact327 fact347 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact381 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact257 fact380 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact382 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic8 _ _ _ fact344 fact321 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact383 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic31 _ _ _ fact382 fact378 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact384 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact417 fact383 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact385 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact245 fact324 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact386 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic103 _ _ _ Shared03.fact253 fact366 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact387 : ¬(PreconnectedSpace (sp7)) :=
  have _h750 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h751 : Nonempty Bool := condition2
  propLogic69 _ _ _ Shared03.fact283 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact388 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h754 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h755 : Nonempty Bool := condition2
  propLogic69 _ _ _ Shared01.fact48 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact389 : LocallyConnectedSpace (sp7) :=
  propLogic56 _ _ _ fact325 Shared02.fact536 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact390 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic150 _ _ _ fact360 Shared03.fact262 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact391 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact390 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact392 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h764 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h765 : Nonempty Bool := condition2
  propLogic59 _ _ _ fact331 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact393 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h768 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h769 : Nonempty Bool := condition2
  propLogic59 _ _ _ fact336 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact394 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h772 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h773 : Nonempty Bool := condition2
  propLogic59 _ _ _ fact338 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h776 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h777 : Nonempty Bool := condition2
  propLogic59 _ _ _ fact340 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact396 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic22 _ _ _ fact327 fact369 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact397 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h782 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h783 : Nonempty Bool := condition2
  propLogic59 _ _ _ fact396 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact398 : ¬(DiscreteTopology (sp7)) :=
  have _h786 : Nonempty Bool := condition2
  propLogic52 _ _ fact330 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact399 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h789 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h790 : Nonempty Bool := condition2
  propLogic64 _ _ _ fact348 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact400 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  have _h793 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h794 : Nonempty Bool := condition2
  propLogic100 _ _ _ _ _ _ _ _ _ _ _ _ _ fact350 Shared01.fact50 Shared03.fact249 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact401 : ¬(ContractibleSpace (sp7)) :=
  propLogic69 _ _ _ Shared01.fact49 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic63 _ _ _ Shared01.fact57 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact403 : CompactSpace (sp7) :=
  propLogic56 _ _ _ fact344 Shared03.fact240 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact404 : LocallyCompactSpace (sp7) :=
  propLogic56 _ _ _ fact356 Shared03.fact280 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact405 : SigmaCompactSpace (sp7) :=
  propLogic56 _ _ _ fact345 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact406 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  have _h808 : Nonempty TopologyByExample.RigidDendrite := condition316
  propLogic25 _ _ fact355 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact407 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic72 _ _ _ fact406 Shared01.fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact408 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic59 _ _ _ fact361 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact409 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem fact410 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
private theorem fact411 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ fact410 fact369 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact412 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h820 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h821 : Nonempty Bool := condition2
  propLogic159 _ _ _ _ _ _ _ _ _ _ _ _ fact335 fact411 Shared03.fact249 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact413 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact414 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h826 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h827 : Nonempty Bool := condition2
  propLogic61 _ _ _ _ _ _ _ _ _ _ _ _ fact335 fact327 fact411 Shared03.fact249 Shared03.fact252 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact415 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact413 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact416 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h832 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h833 : Nonempty Bool := condition2
  propLogic63 _ _ _ Shared01.fact77 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact417 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h836 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h837 : Nonempty Bool := condition2
  propLogic160 _ _ _ _ _ fact344 fact329 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact418 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h840 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h841 : Nonempty Bool := condition2
  propLogic64 _ _ _ fact328 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact419 : RegularSpace (sp7) :=
  propLogic56 _ _ _ fact347 Shared03.fact287 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact420 : T1Space (sp7) :=
  propLogic56 _ _ _ fact322 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact421 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic85 _ _ _ _ _ fact405 fact419 fact420 fact400 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact422 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp7)))
private theorem fact423 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic56 _ _ _ fact380 Shared02.fact522 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact424 : SecondCountableTopology (sp7) :=
  propLogic56 _ _ _ fact327 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact425 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact426 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact425 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact427 : CompletelyNormalSpace (sp7) :=
  have _h861 : Nonempty Bool := condition2
  propLogic97 _ _ _ Shared03.fact243 fact426 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact428 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic19 _ _ _ _ fact424 fact427 fact423 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact429 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic56 _ _ _ fact324 Shared03.fact244 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact430 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic56 _ _ _ fact366 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact431 : ¬(PreconnectedSpace (sp10)) :=
  have _h869 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h870 : Nonempty ℕ := condition222
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact432 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h873 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h874 : Nonempty ℕ := condition222
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact433 : LocallyConnectedSpace (sp10) :=
  propLogic79 _ _ _ fact325 Shared03.fact400 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact434 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact431 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact435 : T1Space (sp10) :=
  propLogic79 _ _ _ fact322 Shared03.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact436 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic81 _ _ _ fact331 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact437 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic0 _ _ _ fact435 fact436 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact438 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic81 _ _ _ fact336 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact439 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic81 _ _ _ fact338 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic81 _ _ _ fact340 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact441 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic81 _ _ _ fact396 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact442 : ¬(DiscreteTopology (sp10)) :=
  propLogic81 _ _ _ fact330 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact443 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic81 _ _ _ fact348 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact444 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic79 _ _ _ fact350 Shared03.fact385 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact445 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact446 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact447 : ¬(CompactSpace (sp10)) :=
  propLogic83 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact448 : LocallyCompactSpace (sp10) :=
  propLogic79 _ _ _ fact356 Shared03.fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact449 : SigmaCompactSpace (sp10) :=
  propLogic79 _ _ _ fact345 Shared03.fact409 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact450 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic83 _ _ _ Shared02.fact148 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact451 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic105 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact452 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h915 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h916 : Nonempty ℕ := condition222
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ fact335 Shared03.fact413 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact453 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact452 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact454 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have _h921 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h922 : Nonempty ℕ := condition222
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ fact366 Shared03.fact407 fact335 Shared03.fact413 fact370 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact455 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact453 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact456 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic132 _ _ _ Shared02.fact154 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact457 : SecondCountableTopology (sp10) :=
  propLogic79 _ _ _ fact327 Shared03.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact458 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic81 _ _ _ fact328 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h933 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h928 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact457 fact458 h933
  exact h928
private theorem fact460 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic79 _ _ _ fact376 Shared03.fact376 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact461 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic79 _ _ _ fact378 Shared03.fact381 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact462 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic79 _ _ _ fact380 Shared03.fact372 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact463 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic79 _ _ _ fact383 Shared03.fact420 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact464 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic79 _ _ _ fact324 Shared03.fact361 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact465 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic79 _ _ _ fact366 Shared03.fact407 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact466 : ¬(PreconnectedSpace (sp8)) :=
  have _h947 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h948 : Nonempty Bool := condition2
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact467 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h951 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h952 : Nonempty Bool := condition2
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact468 : LocallyConnectedSpace (sp8) :=
  propLogic103 _ _ _ fact325 Shared02.fact536 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact469 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact466 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact470 : T1Space (sp8) :=
  propLogic103 _ _ _ fact322 Shared03.fact269 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact471 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic59 _ _ _ fact331 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact472 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic0 _ _ _ fact470 fact471 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact473 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic59 _ _ _ fact336 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact474 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic59 _ _ _ fact338 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact475 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic59 _ _ _ fact340 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact476 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic59 _ _ _ fact396 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact477 : ¬(DiscreteTopology (sp8)) :=
  propLogic59 _ _ _ fact330 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact478 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic59 _ _ _ fact348 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact479 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic103 _ _ _ fact350 Shared01.fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact480 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact481 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact466 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact482 : CompactSpace (sp8) :=
  propLogic103 _ _ _ fact344 Shared03.fact240 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact483 : LocallyCompactSpace (sp8) :=
  propLogic103 _ _ _ fact356 Shared03.fact280 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact484 : SigmaCompactSpace (sp8) :=
  propLogic103 _ _ _ fact345 Shared01.fact80 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact485 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact486 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic104 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact487 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h993 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h994 : Nonempty Bool := condition2
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ fact335 Shared03.fact249 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact488 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact489 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h999 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h1000 : Nonempty Bool := condition2
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact366 Shared03.fact252 fact335 Shared03.fact249 fact370 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact490 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact488 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact491 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact492 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic158 _ _ _ _ _ fact344 Shared03.fact240 fact329 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact493 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic59 _ _ _ fact328 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact494 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic103 _ _ _ fact376 Shared02.fact550 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact495 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic103 _ _ _ fact378 Shared02.fact551 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact496 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic103 _ _ _ fact380 Shared02.fact522 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact497 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic103 _ _ _ fact383 Shared02.fact552 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact498 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic103 _ _ _ fact324 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact499 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic103 _ _ _ fact366 Shared03.fact252 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact500 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact501 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact502 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic56 _ _ _ fact321 fact326 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact503 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic124 _ _ _ fact502 fact330 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact504 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact503 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact505 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact506 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
private theorem fact507 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic87 _ _ _ fact506 fact360 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact508 : ¬(PreconnectedSpace (sp9)) :=
  have _h1037 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h1038 : Nonempty Unit := condition125
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact509 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h1041 : Nonempty TopologyByExample.RigidDendrite := condition316
  have _h1042 : Nonempty Unit := condition125
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact510 : LocallyConnectedSpace (sp9) :=
  propLogic79 _ _ _ fact325 Shared00.fact278 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact511 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact508 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact512 : T1Space (sp9) :=
  propLogic79 _ _ _ fact322 Shared00.fact288 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact513 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic81 _ _ _ fact331 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact514 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic0 _ _ _ fact512 fact513 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact515 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic81 _ _ _ fact336 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact516 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic81 _ _ _ fact338 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic81 _ _ _ fact340 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact518 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic81 _ _ _ fact396 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact519 : ¬(DiscreteTopology (sp9)) :=
  propLogic81 _ _ _ fact330 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact520 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic81 _ _ _ fact348 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact521 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic79 _ _ _ fact350 Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact522 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact509 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact523 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact508 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact524 : CompactSpace (sp9) :=
  propLogic79 _ _ _ fact344 Shared00.fact265 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact525 : LocallyCompactSpace (sp9) :=
  propLogic79 _ _ _ fact356 Shared00.fact277 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact526 : SigmaCompactSpace (sp9) :=
  propLogic79 _ _ _ fact345 Shared00.fact287 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact527 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic83 _ _ _ Shared00.fact281 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact528 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic105 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact529 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h1083 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h1084 : Nonempty Unit := condition125
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ fact335 Shared00.fact289 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact530 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact529 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact531 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h1089 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h1090 : Nonempty Unit := condition125
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ fact366 Shared00.fact286 fact335 Shared00.fact289 fact370 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact532 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact530 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact533 : TopologyByExample.RigidSpace (sp9) :=
  have _h1095 : Nontrivial TopologyByExample.RigidDendrite := condition363
  have _h1096 : Nonempty Unit := condition125
  propLogic294 _ _ _ _ _ _ _ _ _ _ _ fact335 Shared00.fact289 fact367 Shared00.fact282 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact534 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic154 _ _ _ _ _ fact344 Shared00.fact265 fact329 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact535 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic81 _ _ _ fact328 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact536 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic79 _ _ _ fact376 Shared00.fact272 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact537 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic79 _ _ _ fact378 Shared00.fact273 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact538 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic79 _ _ _ fact380 Shared00.fact270 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact539 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic79 _ _ _ fact383 Shared00.fact290 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact540 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic79 _ _ _ fact324 Shared00.fact268 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact541 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic79 _ _ _ fact366 Shared00.fact286 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition542 : Nonempty unitInterval := by
  have h1116 : Nonempty unitInterval := inferInstance
  exact h1116
private theorem fact543 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h1115 : Nonempty ℕ := condition222
  have _h1117 : Nonempty unitInterval := condition542
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact544 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h1120 : Nonempty ℕ := condition222
  have _h1121 : Nonempty unitInterval := condition542
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact545 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact400 Shared03.fact464 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact546 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact543 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact547 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact397 Shared03.fact458 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact548 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact479 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact549 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic0 _ _ _ fact547 fact548 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact550 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact478 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact551 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact480 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact552 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact553 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact473 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact554 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact454 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact555 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic30 _ _ _ Shared03.fact471 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact556 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact385 Shared03.fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact557 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact544 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact558 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic5 _ _ fact543 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact559 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic109 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact560 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact401 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact561 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact409 Shared03.fact476 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact562 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic109 _ _ _ Shared02.fact148 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact563 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic295 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact564 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h1162 : Nonempty ℕ := condition222
  have _h1163 : Nonempty unitInterval := condition542
  propLogic204 _ _ _ _ _ Shared03.fact413 Shared03.fact478 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact565 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact566 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic296 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact407 Shared03.fact475 Shared03.fact357 Shared03.fact460 Shared03.fact447 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact567 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact565 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact568 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic111 _ _ _ Shared02.fact154 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact569 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact570 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact375 Shared03.fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact571 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact376 Shared03.fact453 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact572 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact381 Shared03.fact455 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact573 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact372 Shared03.fact449 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact574 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact420 Shared03.fact481 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact575 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact361 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact576 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic113 _ _ _ Shared03.fact407 Shared03.fact475 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition577 : Nonempty TopologyByExample.PolishLineGap.Space := by
  have h1188 : Nonempty TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.nonempty
  exact h1188
private theorem fact578 : ¬(PreconnectedSpace (sp3)) :=
  have _h1189 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  have _h1190 : Nonempty unitInterval := condition542
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact579 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h1193 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  have _h1194 : Nonempty unitInterval := condition542
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact580 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.embeddableInRealLine
private theorem fact581 : ¬(LocallyCompactSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_locallyCompact
private theorem fact582 : ¬(LocallyConnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic35 _ _ _ fact580 fact581 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact583 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic167 _ _ _ fact582 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact584 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact578 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact585 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.completelyMetrizable
private theorem fact586 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact587 : T2Space TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact586 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact588 : T1Space TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact589 : T1Space (sp3) :=
  propLogic275 _ _ _ fact588 Shared03.fact458 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact590 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_totallyDisconnected
private theorem fact591 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic37 _ _ _ fact580 fact590 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact592 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic167 _ _ _ fact591 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact593 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact589 fact592 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact594 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic167 _ _ _ fact590 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact595 : ¬(TotallySeparatedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic5 _ _ fact590 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact596 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic167 _ _ _ fact595 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact597 : T0Space TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact598 : ¬(ZeroDimensionalSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic35 _ _ _ fact597 fact595 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic167 _ _ _ fact598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact600 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_hasIsolatedPoint
private theorem fact601 : ¬(Subsingleton TopologyByExample.PolishLineGap.Space) :=
  have _h1231 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  propLogic5 _ _ fact600 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact602 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic297 _ _ _ fact600 fact601 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
private theorem fact603 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic167 _ _ _ fact602 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact604 : ¬(DiscreteTopology TopologyByExample.PolishLineGap.Space) :=
  propLogic6 _ _ fact582 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact605 : ¬(DiscreteTopology (sp3)) :=
  propLogic167 _ _ _ fact604 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact606 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic6 _ _ fact591 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact607 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic167 _ _ _ fact606 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact608 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact609 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic275 _ _ _ fact608 Shared03.fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact610 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact579 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact611 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact578 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact612 : RegularSpace TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact586 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact613 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic78 _ _ _ fact612 fact581 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact614 : ¬(CompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic6 _ _ fact613 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact615 : ¬(CompactSpace (sp3)) :=
  propLogic167 _ _ _ fact614 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact616 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic167 _ _ _ fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact617 : SigmaCompactSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.sigmaCompact
private theorem fact618 : SigmaCompactSpace (sp3) :=
  propLogic275 _ _ _ fact617 Shared03.fact476 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact619 : BaireSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact585 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact620 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic123 _ _ _ _ _ fact587 fact619 fact617 fact601 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact621 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic167 _ _ _ fact620 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact622 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic170 _ _ _ fact600 Shared03.fact460 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact623 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1272 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  have _h1273 : Nonempty unitInterval := condition542
  propLogic162 _ _ _ fact582 Shared03.fact464 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact624 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact623 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact625 : SecondCountableTopology TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact626 : SecondCountableTopology (sp3) :=
  propLogic275 _ _ _ fact625 Shared03.fact474 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact627 : T2Space (sp3) :=
  propLogic275 _ _ _ fact587 Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact628 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic115 _ _ _ _ _ fact618 fact626 fact627 fact616 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact629 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact624 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact630 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic118 _ _ _ fact580 fact606 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
private theorem fact631 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic168 _ _ _ fact630 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact632 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem fact633 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic275 _ _ _ fact580 Shared03.fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact634 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact635 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic275 _ _ _ fact634 Shared03.fact453 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact636 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact637 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic275 _ _ _ fact636 Shared03.fact455 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact638 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact639 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic275 _ _ _ fact638 Shared03.fact449 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact640 : ParacompactSpace TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact586 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact641 : NormalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic9 _ _ _ fact640 fact587 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact642 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic31 _ _ _ fact641 fact636 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact643 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic275 _ _ _ fact642 Shared03.fact481 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact644 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic275 _ _ _ fact585 Shared03.fact441 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact645 : TopologicalSpace.SeparableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic4 _ _ fact625 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact646 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic275 _ _ _ fact645 Shared03.fact475 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact647 : ¬(PreconnectedSpace (sp6)) :=
  have _h1320 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  have _h1321 : Nonempty Unit := condition125
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact648 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h1324 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  have _h1325 : Nonempty Unit := condition125
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact649 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic167 _ _ _ fact582 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact650 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact647 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact651 : T1Space (sp6) :=
  propLogic275 _ _ _ fact588 Shared00.fact288 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact652 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic167 _ _ _ fact591 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact653 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact654 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic167 _ _ _ fact590 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact655 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic167 _ _ _ fact595 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact656 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic167 _ _ _ fact598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact657 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic167 _ _ _ fact602 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact658 : ¬(DiscreteTopology (sp6)) :=
  propLogic167 _ _ _ fact604 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact659 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic167 _ _ _ fact606 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact660 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic275 _ _ _ fact608 Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact661 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact648 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact662 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact647 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact663 : ¬(CompactSpace (sp6)) :=
  propLogic167 _ _ _ fact614 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact664 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic167 _ _ _ fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact665 : SigmaCompactSpace (sp6) :=
  propLogic275 _ _ _ fact617 Shared00.fact287 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact666 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic274 _ _ _ Shared00.fact281 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact667 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic298 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact668 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1366 : Nonempty TopologyByExample.PolishLineGap.Space := condition577
  have _h1367 : Nonempty Unit := condition125
  propLogic162 _ _ _ fact582 Shared00.fact278 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact669 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact668 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact670 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic115 _ _ _ _ _ fact617 fact625 fact587 fact581 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact671 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic299 _ _ _ _ _ _ _ _ _ _ fact645 Shared00.fact286 fact600 Shared00.fact267 fact670 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact672 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact669 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact673 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic168 _ _ _ fact630 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact674 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem fact675 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic275 _ _ _ fact580 Shared00.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact676 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic275 _ _ _ fact634 Shared00.fact272 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact677 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic275 _ _ _ fact636 Shared00.fact273 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact678 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic275 _ _ _ fact638 Shared00.fact270 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact679 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic275 _ _ _ fact642 Shared00.fact290 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact680 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic275 _ _ _ fact585 Shared00.fact268 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact681 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic275 _ _ _ fact645 Shared00.fact286 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact3, fact4, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact30, fact29, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact30) (dec_false fact29) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact35, fact36⟩, realises40⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact38, fact39, fact40, fact41, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact42, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact42) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨fact70, fact71⟩, realises41⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact73, fact75, fact76, fact83, fact84, fact87, fact81, fact88, fact91, fact94, fact95, fact82, fact80, fact74, fact72, fact79, fact98, fact99, fact100, fact102, fact105, fact106, fact111, fact113, fact89, fact115, fact114, fact119, fact118, fact122, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact73) (dec_true fact75) (dec_true fact76) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact81) (dec_false fact88) (dec_false fact91) (dec_false fact94) (dec_false fact95) (dec_false fact82) (dec_false fact80) (dec_true fact74) (dec_true fact72) (dec_true fact79) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact102) (dec_false fact105) (dec_false fact106) (dec_false fact111) (dec_false fact113) (dec_true fact89) (dec_false fact115) (dec_false fact114) (dec_false fact119) (dec_false fact118) (dec_false fact122) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact123, fact124⟩, realises50⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact126, fact127, fact128, fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact130, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact130) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_true fact145) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact158, fact159⟩, realises52⟩
-- 0000000000000000000100000000111: sum(discrete-rational-extension, real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(PreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact162, fact163, fact164, fact165, fact168, fact171, fact173, fact175, fact181, fact182, fact183, fact185, fact167, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact196, fact197, fact200, fact201, fact202, fact207, fact206, fact209, fact211, fact214, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879572480 : Nat).testBit i.val) :=
  Core.mk_realises 1879572480 (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact168) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_false fact167) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact196) (dec_false fact197) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact207) (dec_false fact206) (dec_false fact209) (dec_true fact211) (dec_true fact214) (dec_true fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879572480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact220, fact221⟩, realises79⟩
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact224, fact225, fact226, fact227, fact229, fact230, fact231, fact232, fact233, fact237, fact238, fact239, fact228, fact240, fact241, fact242, fact244, fact246, fact248, fact249, fact250, fact251, fact252, fact253, fact258, fact261, fact260, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact228) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact244) (dec_true fact246) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact258) (dec_false fact261) (dec_false fact260) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact266, fact267⟩, realises82⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact273, fact274, fact275, fact277, fact279, fact276, fact280, fact281, fact282, fact283, fact271, fact284, fact278, fact286, fact287, fact288, fact289, fact290, fact291, fact270, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_false fact279) (dec_false fact276) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact271) (dec_false fact284) (dec_false fact278) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_true fact270) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact303, fact304⟩, realises84⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨fact194, fact193, fact305, fact306, fact307, fact170, fact172, fact174, fact180, fact236, fact235, fact184, fact166, fact308, fact309, fact176, fact243, fact245, fact247, fact311, fact310, fact254, fact312, fact315, fact257, fact179, fact205, fact208, fact210, fact213, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true fact194) (dec_true fact193) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_false fact180) (dec_false fact236) (dec_false fact235) (dec_false fact184) (dec_false fact166) (dec_false fact308) (dec_true fact309) (dec_true fact176) (dec_true fact243) (dec_true fact245) (dec_false fact247) (dec_false fact311) (dec_true fact310) (dec_true fact254) (dec_true fact312) (dec_false fact315) (dec_false fact257) (dec_false fact179) (dec_false fact205) (dec_false fact208) (dec_true fact210) (dec_true fact213) (dec_true fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨fact219, fact199⟩, realises95⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact317, fact318, fact319, fact320, fact333, fact332, fact337, fact339, fact341, fact342, fact343, fact349, fact351, fact352, fact353, fact354, fact357, fact358, fact359, fact362, fact364, fact365, fact371, fact372, fact373, fact374, fact375, fact377, fact379, fact381, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact333) (dec_false fact332) (dec_false fact337) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact349) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact377) (dec_true fact379) (dec_true fact381) (dec_true fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact385, fact386⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact407, fact408, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact421, fact422, fact423, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405) (dec_false fact407) (dec_false fact408) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact421) (dec_true fact422) (dec_true fact423) (dec_true fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact429, fact430⟩, realises119⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact431, fact432, fact433, fact434, fact437, fact436, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact459, fact458, fact460, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact437) (dec_false fact436) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact459) (dec_false fact458) (dec_true fact460) (dec_true fact461) (dec_true fact462) (dec_true fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact464, fact465⟩, realises137⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact466, fact467, fact468, fact469, fact472, fact471, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact472) (dec_false fact471) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_true fact483) (dec_true fact484) (dec_false fact485) (dec_true fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact498, fact499⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨fact335, fact501, fact325, fact503, fact504, fact331, fact336, fact338, fact340, fact396, fact330, fact348, fact350, fact500, fact334, fact344, fact356, fact345, fact406, fact361, fact411, fact505, fact370, fact507, fact367, fact329, fact328, fact376, fact378, fact380, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true fact335) (dec_true fact501) (dec_true fact325) (dec_false fact503) (dec_false fact504) (dec_false fact331) (dec_false fact336) (dec_false fact338) (dec_false fact340) (dec_false fact396) (dec_false fact330) (dec_false fact348) (dec_true fact350) (dec_true fact500) (dec_true fact334) (dec_true fact344) (dec_true fact356) (dec_true fact345) (dec_false fact406) (dec_false fact361) (dec_false fact411) (dec_false fact505) (dec_false fact370) (dec_false fact507) (dec_true fact367) (dec_false fact329) (dec_false fact328) (dec_true fact376) (dec_true fact378) (dec_true fact380) (dec_true fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨fact324, fact366⟩, realises155⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨fact508, fact509, fact510, fact511, fact514, fact513, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_false fact511) (dec_false fact514) (dec_false fact513) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_true fact525) (dec_true fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_true fact537) (dec_true fact538) (dec_true fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact540, fact541⟩, realises157⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact543, fact544, fact545, fact546, fact549, fact548, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact549) (dec_false fact548) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_true fact572) (dec_true fact573) (dec_true fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact575, fact576⟩, realises169⟩
-- 0000000000001000010000000011111: reciprocal-deletion-plus-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) := ⟨fact578, fact579, fact583, fact584, fact593, fact592, fact594, fact596, fact599, fact603, fact605, fact607, fact609, fact610, fact611, fact615, fact616, fact618, fact621, fact622, fact623, fact624, fact628, fact629, fact631, fact632, fact633, fact635, fact637, fact639, fact643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  Core.mk_realises 2080509952 (dec_false fact578) (dec_false fact579) (dec_false fact583) (dec_false fact584) (dec_false fact593) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_false fact599) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact609) (dec_false fact610) (dec_false fact611) (dec_false fact615) (dec_false fact616) (dec_true fact618) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact628) (dec_false fact629) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_true fact635) (dec_true fact637) (dec_true fact639) (dec_true fact643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ unitInterval), inferInstance, ⟨fact644, fact646⟩, realises226⟩
-- 0000000000001000010100000011111: reciprocal-deletion-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ Unit), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) := ⟨fact647, fact648, fact649, fact650, fact653, fact652, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ Unit) = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  Core.mk_realises 2081034240 (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact653) (dec_false fact652) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ Unit), inferInstance, ⟨fact680, fact681⟩, realises227⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
