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
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h11 : Nonempty (ℝ × ℝ) := condition1
  have _h12 : Nonempty (ℕ → ℕ) := condition2
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact5 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared01.fact49 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact200 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact228 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact11 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact232 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact236 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared01.fact53 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact14 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared01.fact31 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact214 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact18 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared01.fact3 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact19 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared01.fact48 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact20 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared01.fact54 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact212 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic63 _ _ _ Shared03.fact205 Shared01.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h51 : Nonempty (ℝ × ℝ) := condition1
  have _h52 : Nonempty (ℕ → ℕ) := condition2
  propLogic228 _ _ _ Shared03.fact210 Shared01.fact49 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic18 _ _ _ Shared03.fact187 Shared01.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact27 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared01.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact28 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared03.fact221 Shared01.fact28 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact198 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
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
  have h62 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) fact28 fact29 h67
  exact h62
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared03.fact191 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact32 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared03.fact199 Shared01.fact36 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact33 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared03.fact190 Shared01.fact25 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact34 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared03.fact233 Shared01.fact59 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared03.fact182 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact36 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared03.fact223 Shared01.fact19 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty (ℕ → Bool) := by
  have h82 : Nonempty (ℕ → Bool) := inferInstance
  exact h82
private theorem fact38 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h81 : Nonempty (ℝ × ℝ) := condition1
  have _h83 : Nonempty (ℕ → Bool) := condition37
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h86 : Nonempty (ℝ × ℝ) := condition1
  have _h87 : Nonempty (ℕ → Bool) := condition37
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact40 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact41 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ Shared03.fact467 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact42 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact43 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic52 _ _ _ Shared03.fact343 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ Shared03.fact205 Shared03.fact322 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h102 : Nonempty (ℝ × ℝ) := condition1
  have _h103 : Nonempty (ℕ → Bool) := condition37
  propLogic228 _ _ _ Shared03.fact210 Shared03.fact470 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact49 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic94 _ _ _ Shared02.fact225 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact50 : PreconnectedSpace (ℝ × ℝ) :=
  propLogic110 _ _ Shared03.fact193 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact51 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic110 _ _ Shared03.fact203 Shared03.fact203 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact52 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h116 : Nonempty (ℕ → Bool) := condition37
  propLogic165 _ _ _ _ _ fact50 fact51 Shared03.fact449 Shared03.fact180 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := by
  have h120 : Nonempty (ℝ × ℝ) := condition1
  let : Nonempty (ℝ × ℝ) := h120
  have h119 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  exact h119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty Bool := by
  have h123 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h123
  have h122 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h123
    exact (inferInstance))
  exact h122
private theorem fact55 : ¬(PreconnectedSpace (sp5)) :=
  have _h121 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition53
  have _h124 : Nonempty Bool := condition54
  propLogic105 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h127 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition53
  have _h128 : Nonempty Bool := condition54
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact57 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic78 _ _ _ fact5 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact59 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic78 _ _ _ fact7 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact60 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic78 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact62 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic78 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact63 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic78 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact64 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic78 _ _ _ fact12 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic78 _ _ _ fact13 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact66 : ¬(DiscreteTopology (sp5)) :=
  propLogic78 _ _ _ fact14 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic78 _ _ _ fact15 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact68 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact69 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact70 : ¬(CompactSpace (sp5)) :=
  propLogic78 _ _ _ fact18 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact71 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic78 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact72 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic78 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact74 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic116 _ _ _ Shared02.fact95 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h167 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition53
  have _h168 : Nonempty Bool := condition54
  propLogic147 _ _ _ fact5 Shared02.fact99 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact77 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic1 _ _ _ fact25 Shared03.fact356 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact78 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact79 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic98 _ _ _ Shared02.fact105 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact80 : SecondCountableTopology (sp5) :=
  propLogic76 _ _ _ fact28 Shared03.fact350 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact81 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic78 _ _ _ fact29 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h183 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h178 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact80 fact81 h183
  exact h178
private theorem fact83 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic78 _ _ _ fact31 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact84 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic76 _ _ _ fact32 Shared02.fact91 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact85 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic76 _ _ _ fact33 Shared02.fact89 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact86 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic76 _ _ _ fact34 Shared02.fact114 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact87 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic76 _ _ _ fact35 Shared03.fact309 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact88 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic76 _ _ _ fact36 Shared03.fact351 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact89 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h197 : Nonempty (ℝ × ℝ) := condition1
  have _h198 : Nonempty Bool := condition54
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact90 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h201 : Nonempty (ℝ × ℝ) := condition1
  have _h202 : Nonempty Bool := condition54
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact91 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact210 Shared02.fact99 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact92 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact89 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact93 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact200 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact94 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact96 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact228 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact97 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact232 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact98 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact236 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact219 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact100 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact197 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact214 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact102 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact90 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact103 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact104 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact180 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact105 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact207 Shared02.fact98 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact106 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact226 Shared02.fact108 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic52 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact108 : TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic82 _ _ _ Shared02.fact95 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact109 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h241 : Nonempty (ℝ × ℝ) := condition1
  have _h242 : Nonempty Bool := condition54
  propLogic168 _ _ _ _ _ Shared03.fact228 Shared03.fact357 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact111 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic18 _ _ _ Shared03.fact187 Shared03.fact356 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact113 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic94 _ _ _ Shared02.fact105 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact114 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) :=
  have _h253 : Nonempty Bool := condition54
  propLogic165 _ _ _ _ _ fact50 fact51 Shared03.fact332 Shared03.fact180 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact198 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact191 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact117 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact199 Shared02.fact91 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact118 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact190 Shared02.fact89 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact119 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact233 Shared02.fact114 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact182 Shared03.fact309 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact121 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic71 _ _ _ Shared03.fact223 Shared03.fact351 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact122 : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h270 : Nonempty Bool := condition54
  have _h271 : Nonempty (ℝ × ℝ) := condition1
  propLogic78 _ _ _ Shared03.fact469 («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact123 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h274 : Nonempty Bool := condition54
  have _h275 : Nonempty (ℝ × ℝ) := condition1
  propLogic78 _ _ _ Shared02.fact84 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact124 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact99 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact125 : ¬(Subsingleton (ℝ × ℝ)) :=
  propLogic7 _ _ Shared03.fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × ℝ)))
private theorem fact126 : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic117 _ _ _ Shared03.fact320 fact125 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact127 : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact128 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h286 : Nonempty Bool := condition54
  have _h287 : Nonempty (ℝ × ℝ) := condition1
  propLogic77 _ _ _ Shared03.fact230 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact129 : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h290 : Nonempty Bool := condition54
  have _h291 : Nonempty (ℝ × ℝ) := condition1
  propLogic77 _ _ _ Shared03.fact228 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact130 : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h294 : Nonempty Bool := condition54
  have _h295 : Nonempty (ℝ × ℝ) := condition1
  propLogic77 _ _ _ Shared03.fact232 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact131 : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have _h298 : Nonempty Bool := condition54
  have _h299 : Nonempty (ℝ × ℝ) := condition1
  propLogic77 _ _ _ Shared03.fact236 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have _h302 : Nonempty Bool := condition54
  have _h303 : Nonempty (ℝ × ℝ) := condition1
  propLogic77 _ _ _ Shared03.fact219 («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact133 : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have _h306 : Nonempty Bool := condition54
  propLogic57 _ _ Shared03.fact197 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact134 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have _h309 : Nonempty Bool := condition54
  have _h310 : Nonempty (ℝ × ℝ) := condition1
  propLogic98 _ _ _ Shared03.fact214 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact135 : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact108 Shared03.fact226 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact136 : RegularSpace (ℝ × ℝ) :=
  propLogic110 _ _ Shared03.fact269 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact137 : RegularSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact329 fact136 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact138 : T1Space (ℝ × ℝ) :=
  propLogic110 _ _ Shared03.fact257 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact139 : T1Space ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact453 fact138 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact140 : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
  have _h324 : Nonempty Bool := condition54
  have _h325 : Nonempty (ℝ × ℝ) := condition1
  propLogic98 _ _ _ Shared03.fact191 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact141 : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  propLogic101 _ _ _ _ _ fact135 fact137 fact139 fact140 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact142 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic78 _ _ _ Shared02.fact85 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogic118 _ _ _ Shared02.fact92 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact144 : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have _h333 : Nonempty Bool := condition54
  have _h334 : Nonempty (ℝ × ℝ) := condition1
  propLogic77 _ _ _ Shared03.fact180 («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact145 : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact98 Shared03.fact207 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact146 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic79 _ _ _ Shared02.fact101 Shared03.fact212 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact147 : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic77 _ _ _ Shared03.fact205 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact148 : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact318 fact51 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact149 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
private theorem fact150 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
private theorem fact151 : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact317 fact150 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact152 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic245 _ _ _ _ _ Shared03.fact308 Shared03.fact187 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact153 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact316 fact149 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact154 : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
  have _h353 : Nonempty Bool := condition54
  have _h354 : Nonempty (ℝ × ℝ) := condition1
  propLogic118 _ _ _ Shared02.fact105 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact155 : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact350 Shared03.fact221 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact156 : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
  have _h360 : Nonempty Bool := condition54
  have _h361 : Nonempty (ℝ × ℝ) := condition1
  propLogic98 _ _ _ Shared03.fact198 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h363 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h356 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) fact155 fact156 h363
  exact h356
private theorem fact158 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic246 _ _ _ _ _ _ _ _ Shared03.fact308 Shared03.fact199 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact159 : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact89 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact160 : CompletelyNormalSpace ((Bool) × (ℝ × ℝ)) :=
  have _h370 : Nonempty Bool := condition54
  propLogic53 _ _ _ Shared03.fact308 Shared03.fact186 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact161 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic12 _ _ _ _ fact155 fact160 fact159 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact162 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact309 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact163 : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact351 Shared03.fact223 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact164 : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic110 _ _ Shared03.fact192 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact165 : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  propLogic179 _ _ Shared03.fact195 Shared03.fact195 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact166 : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic7 _ _ Shared03.fact200 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × ℝ)))
private theorem fact167 : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem fact168 : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic111 _ _ Shared03.fact194 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h386 : (SecondCountableTopology (ℝ × ℝ)) → (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : SecondCountableTopology (ℝ × ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
  have h385 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (SecondCountableTopology (ℝ × ℝ)) Shared03.fact221 Shared03.fact198 h386
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h389 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h389
private theorem fact171 : ¬(PreconnectedSpace (sp0)) :=
  have _h388 : Nonempty (ℕ → Bool) := condition37
  have _h390 : Nonempty TopologyByExample.OpenRigidDendrite := condition170
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact172 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h393 : Nonempty (ℕ → Bool) := condition37
  have _h394 : Nonempty TopologyByExample.OpenRigidDendrite := condition170
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact173 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic50 _ _ _ Shared03.fact470 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact174 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact175 : T1Space (sp0) :=
  propLogic71 _ _ _ Shared03.fact454 Shared00.fact193 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic52 _ _ _ Shared00.fact207 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact177 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic31 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp0)))
private theorem fact178 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic52 _ _ _ Shared00.fact212 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact179 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic52 _ _ _ Shared00.fact213 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic52 _ _ _ Shared00.fact215 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact181 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic50 _ _ _ Shared03.fact473 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact182 : ¬(DiscreteTopology (sp0)) :=
  propLogic50 _ _ _ Shared03.fact321 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact183 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic52 _ _ _ Shared00.fact208 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact184 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic71 _ _ _ Shared02.fact323 Shared00.fact194 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact185 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact186 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact187 : ¬(CompactSpace (sp0)) :=
  propLogic52 _ _ _ Shared00.fact179 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact188 : LocallyCompactSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact334 Shared00.fact188 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact189 : SigmaCompactSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact341 Shared00.fact190 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared03.fact343 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic63 _ _ _ Shared03.fact322 Shared00.fact204 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h436 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h436
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h435 : Nonempty (ℕ → Bool) := condition37
  have _h437 : Nontrivial TopologyByExample.OpenRigidDendrite := condition192
  propLogic233 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact232 Shared00.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact194 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact195 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic247 _ _ _ _ Shared00.fact209 Shared00.fact211 Shared00.fact203 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h444 : Nonempty (ℕ → Bool) := condition37
  have _h445 : Nontrivial TopologyByExample.OpenRigidDendrite := condition192
  propLogic234 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact352 Shared00.fact211 Shared02.fact232 Shared00.fact185 fact195 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact197 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact198 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact225 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact199 : SecondCountableTopology (sp0) :=
  propLogic71 _ _ _ Shared03.fact452 Shared00.fact186 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact200 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic52 _ _ _ Shared00.fact198 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h456 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h451 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact199 fact200 h456
  exact h451
private theorem fact202 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact464 Shared00.fact195 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact203 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact465 Shared00.fact196 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact204 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact459 Shared00.fact197 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact482 Shared00.fact214 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact310 Shared00.fact177 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact207 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic71 _ _ _ Shared03.fact352 Shared00.fact211 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact208 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic248 _ _ _ _ Shared00.fact189 Shared00.fact192 Shared00.fact203 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact209 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact208 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact210 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ Shared00.fact209 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact211 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ Shared00.fact179 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic84 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact214 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic249 _ _ _ Shared00.fact209 Shared00.fact203 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic69 _ _ _ fact214 Shared00.fact203 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition216 : Nonempty Unit := by
  have h486 : Nonempty Unit := inferInstance
  exact h486
private theorem fact217 : ¬(PreconnectedSpace (sp1)) :=
  have _h487 : Nonempty Unit := condition216
  have _h488 : Nonempty TopologyByExample.OpenRigidDendrite := condition170
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact218 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h491 : Nonempty Unit := condition216
  have _h492 : Nonempty TopologyByExample.OpenRigidDendrite := condition170
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact219 : LocallyConnectedSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact200 Shared00.fact205 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact221 : T1Space (sp1) :=
  propLogic71 _ _ _ Shared01.fact208 Shared00.fact193 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact222 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact207 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact223 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic31 _ _ _ fact221 fact222 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact224 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact212 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact225 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact213 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact215 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact210 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact228 : ¬(DiscreteTopology (sp1)) :=
  propLogic52 _ _ _ Shared00.fact200 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact229 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact208 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact230 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic71 _ _ _ Shared01.fact196 Shared00.fact194 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact231 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact232 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact233 : ¬(CompactSpace (sp1)) :=
  propLogic52 _ _ _ Shared00.fact179 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact234 : LocallyCompactSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact199 Shared00.fact188 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact235 : SigmaCompactSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact206 Shared00.fact190 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact236 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic50 _ _ _ Shared01.fact201 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact237 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic197 _ _ _ Shared01.fact198 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact238 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h533 : Nonempty Unit := condition216
  have _h534 : Nontrivial TopologyByExample.OpenRigidDendrite := condition192
  propLogic233 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact209 Shared00.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact240 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h539 : Nonempty Unit := condition216
  have _h540 : Nontrivial TopologyByExample.OpenRigidDendrite := condition192
  propLogic234 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact205 Shared00.fact211 Shared01.fact209 Shared00.fact185 fact195 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact241 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact242 : TopologyByExample.RigidSpace (sp1) :=
  have _h545 : Nonempty Unit := condition216
  have _h546 : Nontrivial TopologyByExample.OpenRigidDendrite := condition192
  propLogic250 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact209 Shared00.fact185 Shared01.fact202 Shared00.fact209 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact243 : SecondCountableTopology (sp1) :=
  propLogic71 _ _ _ Shared01.fact204 Shared00.fact186 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact244 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic52 _ _ _ Shared00.fact198 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h553 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h548 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact243 fact244 h553
  exact h548
private theorem fact246 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact194 Shared00.fact195 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact247 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact195 Shared00.fact196 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact248 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact192 Shared00.fact197 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact249 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact210 Shared00.fact214 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact187 Shared00.fact177 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact251 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic71 _ _ _ Shared01.fact205 Shared00.fact211 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty TopologyByExample.MetricFan := by
  have h568 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h568
private theorem fact253 : ¬(PreconnectedSpace (sp2)) :=
  have _h567 : Nonempty (ℕ → Bool) := condition37
  have _h569 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic50 _ _ _ Shared01.fact72 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact254 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h572 : Nonempty (ℕ → Bool) := condition37
  have _h573 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic50 _ _ _ Shared01.fact74 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact255 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic93 _ _ _ Shared01.fact121 Shared00.fact119 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact256 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact257 : TotallySeparatedSpace (sp2) :=
  propLogic18 _ _ _ Shared01.fact127 Shared00.fact122 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact258 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic18 _ _ _ Shared01.fact115 Shared00.fact114 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact259 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  have _h584 : Nonempty (ℕ → Bool) := condition37
  have _h585 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic58 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact323 Shared02.fact188 Shared02.fact234 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact260 : ¬(ContractibleSpace (sp2)) :=
  propLogic50 _ _ _ Shared01.fact75 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact261 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic65 _ _ _ Shared01.fact98 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact262 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h593 : Nonempty (ℕ → Bool) := condition37
  have _h594 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic52 _ _ _ Shared02.fact172 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact263 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic120 _ _ _ fact262 Shared02.fact224 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact264 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact265 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact266 : T1Space (sp2) :=
  propLogic18 _ _ _ Shared03.fact454 Shared02.fact233 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h604 : (ZeroDimensionalSpace (sp2)) → (SecondCountableTopology (sp2)) → (T1Space (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp2
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp2) := h1
      let : SecondCountableTopology (sp2) := h2
      let : T1Space (sp2) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)
    have h601 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic21 (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) (T1Space (sp2)) (ZeroDimensionalSpace (sp2)) Shared02.fact210 Shared02.fact194 fact266 h604
    exact h601
private theorem fact268 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic21 _ _ _ _ Shared02.fact210 Shared02.fact194 fact266 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp2)))
private theorem fact269 : ¬(PreconnectedSpace (sp3)) :=
  have _h608 : Nonempty (ℕ → Bool) := condition37
  have _h609 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h612 : Nonempty (ℕ → Bool) := condition37
  have _h613 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact271 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact470 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact273 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact272 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact274 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact359 Shared02.fact237 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact275 : TotallyDisconnectedSpace (sp3) :=
  propLogic71 _ _ _ Shared02.fact232 Shared02.fact234 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact276 : TotallySeparatedSpace (sp3) :=
  propLogic71 _ _ _ Shared01.fact127 Shared00.fact122 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact277 : ZeroDimensionalSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact451 Shared02.fact203 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact278 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact473 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact279 : ¬(DiscreteTopology (sp3)) :=
  propLogic50 _ _ _ Shared03.fact321 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact280 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic71 _ _ _ Shared01.fact115 Shared00.fact114 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact281 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic71 _ _ _ Shared02.fact323 Shared00.fact107 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact282 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact283 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact284 : ¬(CompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact173 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact285 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact198 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact286 : SigmaCompactSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact341 Shared02.fact189 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact343 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact288 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic82 _ _ _ Shared00.fact108 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact289 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h652 : Nonempty (ℕ → Bool) := condition37
  have _h653 : Nonempty TopologyByExample.MetricFan := condition252
  propLogic251 _ _ _ _ _ Shared03.fact334 Shared02.fact198 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact291 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact452 Shared02.fact193 Shared02.fact179 Shared00.fact99 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic65 _ _ _ Shared02.fact225 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact294 : SecondCountableTopology (sp3) :=
  propLogic71 _ _ _ Shared03.fact452 Shared02.fact193 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact295 : T1Space (sp3) :=
  propLogic71 _ _ _ Shared03.fact454 Shared02.fact233 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h668 : (ZeroDimensionalSpace (sp3)) → (SecondCountableTopology (sp3)) → (T1Space (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp3
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp3) := h1
      let : SecondCountableTopology (sp3) := h2
      let : T1Space (sp3) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)
    have h663 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic21 (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) (T1Space (sp3)) (ZeroDimensionalSpace (sp3)) fact277 fact294 fact295 h668
    exact h663
private theorem fact297 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic71 _ _ _ Shared03.fact458 Shared00.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact298 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact464 Shared00.fact98 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact299 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact465 Shared00.fact105 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact300 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact459 Shared02.fact204 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact301 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact482 Shared00.fact123 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact302 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact310 Shared02.fact181 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact352 Shared02.fact230 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : PreconnectedSpace Unit :=
  propLogic2 _ _ Shared01.fact182 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact305 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact306 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact307 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic2 _ _ Shared01.fact185 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact308 : TopologyByExample.HasDispersionPoint Unit :=
  have _h690 : Nonempty Unit := condition216
  propLogic2 _ _ Shared01.fact185 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact309 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic20 _ _ _ fact307 Shared01.fact207 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Unit)))
private theorem fact310 : ZeroDimensionalSpace Unit :=
  propLogic0 _ _ Shared01.fact186 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact311 : T0Space Unit :=
  propLogic0 _ _ Shared01.fact202 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
private theorem fact312 : TotallySeparatedSpace Unit :=
  propLogic23 _ _ _ fact310 fact311 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact313 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared01.fact186 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact314 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact315 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact316 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h707 : (DiscreteTopology Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : DiscreteTopology Unit := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h706 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic0 (DiscreteTopology Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) Shared01.fact186 h707
    exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := by
  have h711 : Nonempty Unit := condition216
  let : Nonempty Unit := h711
  have h710 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := inferInstance
  exact h710
private theorem fact319 : ¬(PreconnectedSpace (sp4)) :=
  have _h709 : Nonempty ℝ := condition0
  have _h712 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition318
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact320 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h715 : Nonempty ℝ := condition0
  have _h716 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition318
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact321 : ¬(LocallyConnectedSpace ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogic52 _ _ _ Shared03.fact415 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact322 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic151 _ _ _ fact321 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact323 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact324 : T1Space ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact208 Shared03.fact406 («conditional_rule.sum-t1» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact325 : T1Space (sp4) :=
  propLogic150 _ _ _ Shared03.fact257 fact324 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact326 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact327 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic31 _ _ _ fact325 fact326 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact328 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact329 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact331 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact332 : ¬(DiscreteTopology (sp4)) :=
  propLogic149 _ _ _ Shared03.fact196 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact333 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact334 : TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact196 Shared03.fact394 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact335 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic150 _ _ _ Shared03.fact246 fact334 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact336 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact337 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact338 : ¬(CompactSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact178 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact339 : LocallyCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact199 Shared03.fact409 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact340 : LocallyCompactSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact206 fact339 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact341 : SigmaCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact206 Shared03.fact429 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact342 : SigmaCompactSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact225 fact341 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact344 : TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact153 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact345 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic152 _ _ _ fact344 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact346 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h769 : Nonempty ℝ := condition0
  have _h770 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition318
  propLogic228 _ _ _ Shared03.fact209 fact321 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact347 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact346 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact348 : SecondCountableTopology ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact204 Shared03.fact373 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact349 : TopologyByExample.ScatteredSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ fact313 Shared03.fact413 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact350 : ¬(DiscreteTopology ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogic52 _ _ _ Shared03.fact387 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact351 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact220 fact348 fact349 fact350 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact352 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact353 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic154 _ _ _ Shared03.fact215 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact354 : CompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact184 Shared03.fact375 («conditional_rule.sum-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact355 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h789 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition318
  propLogic165 _ _ _ _ _ Shared03.fact193 Shared03.fact203 fact354 Shared03.fact178 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact356 : TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact183 Shared03.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact357 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic150 _ _ _ Shared03.fact188 fact356 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact358 : TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact194 Shared03.fact385 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact359 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact241 fact358 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact360 : TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact195 Shared03.fact391 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact361 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact244 fact360 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact362 : TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact192 Shared03.fact382 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact363 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact189 fact362 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact364 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact210 Shared03.fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact365 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact263 fact364 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact366 : TopologicalSpace.IsCompletelyMetrizableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact187 Shared03.fact377 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact367 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact181 fact366 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact368 : TopologicalSpace.SeparableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared01.fact205 Shared03.fact427 («conditional_rule.sum-separable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact369 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact222 fact368 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition370 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := by
  have h822 : Nonempty (ℕ → Bool) := condition37
  let : Nonempty (ℕ → Bool) := h822
  have h821 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := inferInstance
  exact h821
private theorem fact371 : ¬(PreconnectedSpace (sp6)) :=
  have _h820 : Nonempty ℝ := condition0
  have _h823 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition370
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact372 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h826 : Nonempty ℝ := condition0
  have _h827 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition370
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact373 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Unit))) :=
  propLogic50 _ _ _ Shared03.fact470 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact374 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic151 _ _ _ fact373 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact375 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact376 : T1Space ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact454 Shared01.fact208 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact377 : T1Space (sp6) :=
  propLogic150 _ _ _ Shared03.fact257 fact376 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact378 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact379 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic31 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact380 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact381 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact383 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact384 : ¬(DiscreteTopology (sp6)) :=
  propLogic149 _ _ _ Shared03.fact196 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact385 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact386 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared02.fact323 Shared01.fact196 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact387 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic150 _ _ _ Shared03.fact246 fact386 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact388 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact389 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact390 : ¬(CompactSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact178 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact391 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact334 Shared01.fact199 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact392 : LocallyCompactSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact206 fact391 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact393 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact341 Shared01.fact206 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact394 : SigmaCompactSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact225 fact393 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact395 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic149 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact396 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic82 _ _ _ Shared01.fact198 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact397 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic152 _ _ _ fact396 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact398 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h880 : Nonempty ℝ := condition0
  have _h881 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition370
  propLogic228 _ _ _ Shared03.fact209 fact373 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact399 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact400 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic18 _ _ _ Shared03.fact456 Shared01.fact191 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact401 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact268 fact400 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact402 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact399 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact403 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic154 _ _ _ Shared03.fact215 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact404 : CompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact449 Shared01.fact184 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact405 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h896 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition370
  propLogic165 _ _ _ _ _ Shared03.fact193 Shared03.fact203 fact404 Shared03.fact178 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact406 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact458 Shared01.fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact407 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic150 _ _ _ Shared03.fact188 fact406 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact408 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact464 Shared01.fact194 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact409 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact241 fact408 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact410 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact465 Shared01.fact195 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact411 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact244 fact410 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact412 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact459 Shared01.fact192 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact413 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact189 fact412 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact482 Shared01.fact210 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact415 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact263 fact414 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact416 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact310 Shared01.fact187 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact181 fact416 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact418 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic71 _ _ _ Shared03.fact352 Shared01.fact205 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact419 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic150 _ _ _ Shared03.fact222 fact418 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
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
theorem witness87 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact38, fact39, Shared03.fact471, fact40, fact41, Shared03.fact478, Shared03.fact477, Shared03.fact479, Shared03.fact484, Shared03.fact474, Shared03.fact462, Shared03.fact472, Shared03.fact467, fact42, fact43, Shared03.fact447, Shared03.fact468, Shared03.fact476, fact44, fact45, fact46, fact47, Shared03.fact457, fact48, fact49, fact52, Shared03.fact463, Shared03.fact461, Shared03.fact466, Shared03.fact460, Shared03.fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact38) (dec_false fact39) (dec_false Shared03.fact471) (dec_false fact40) (dec_false fact41) (dec_false Shared03.fact478) (dec_false Shared03.fact477) (dec_false Shared03.fact479) (dec_false Shared03.fact484) (dec_false Shared03.fact474) (dec_false Shared03.fact462) (dec_false Shared03.fact472) (dec_false Shared03.fact467) (dec_false fact42) (dec_false fact43) (dec_false Shared03.fact447) (dec_true Shared03.fact468) (dec_true Shared03.fact476) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true Shared03.fact457) (dec_false fact48) (dec_false fact49) (dec_false fact52) (dec_false Shared03.fact463) (dec_false Shared03.fact461) (dec_true Shared03.fact466) (dec_true Shared03.fact460) (dec_true Shared03.fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared03.fact448, Shared03.fact475⟩, realises87⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact55, fact56, fact57, fact58, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact59, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact82, fact81, fact83, fact84, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact59) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact82) (dec_false fact81) (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact87, fact88⟩, realises89⟩
-- 0010000000000000110100100000111: sum(plane, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) := ⟨fact89, fact90, fact91, fact92, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact93, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ (Bool)) = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  Core.mk_realises 1883963396 (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact93) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Bool)), inferInstance, ⟨fact120, fact121⟩, realises91⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨fact122, fact123, fact124, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact141, fact142, fact143, fact144, fact145, fact135, fact146, fact147, fact148, fact151, fact152, fact153, fact154, fact157, fact156, fact140, fact158, fact159, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact135) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_true fact151) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_false fact157) (dec_false fact156) (dec_false fact140) (dec_true fact158) (dec_true fact159) (dec_true fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact162, fact163⟩, realises96⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨fact50, fact164, Shared03.fact210, fact165, fact166, Shared03.fact230, Shared03.fact228, Shared03.fact232, Shared03.fact236, Shared03.fact219, Shared03.fact197, Shared03.fact214, Shared03.fact200, fact167, fact168, Shared03.fact180, Shared03.fact207, Shared03.fact226, Shared03.fact212, Shared03.fact205, fact51, fact150, Shared03.fact187, fact149, Shared03.fact216, fact169, Shared03.fact198, Shared03.fact191, Shared03.fact199, Shared03.fact190, Shared03.fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true fact50) (dec_true fact164) (dec_true Shared03.fact210) (dec_false fact165) (dec_false fact166) (dec_false Shared03.fact230) (dec_false Shared03.fact228) (dec_false Shared03.fact232) (dec_false Shared03.fact236) (dec_false Shared03.fact219) (dec_false Shared03.fact197) (dec_false Shared03.fact214) (dec_false Shared03.fact200) (dec_true fact167) (dec_false fact168) (dec_false Shared03.fact180) (dec_true Shared03.fact207) (dec_true Shared03.fact226) (dec_false Shared03.fact212) (dec_false Shared03.fact205) (dec_true fact51) (dec_true fact150) (dec_true Shared03.fact187) (dec_true fact149) (dec_false Shared03.fact216) (dec_false fact169) (dec_false Shared03.fact198) (dec_false Shared03.fact191) (dec_true Shared03.fact199) (dec_true Shared03.fact190) (dec_true Shared03.fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨Shared03.fact182, Shared03.fact223⟩, realises97⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact171, fact172, fact173, fact174, fact177, fact176, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact193, fact194, fact196, fact197, fact198, fact201, fact200, fact202, fact203, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact177) (dec_false fact176) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact201) (dec_false fact200) (dec_true fact202) (dec_true fact203) (dec_true fact204) (dec_true fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact206, fact207⟩, realises113⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨Shared00.fact185, Shared00.fact184, Shared00.fact205, fact208, fact209, Shared00.fact207, Shared00.fact212, Shared00.fact213, Shared00.fact215, Shared00.fact210, Shared00.fact200, Shared00.fact208, Shared00.fact194, Shared00.fact183, Shared00.fact201, Shared00.fact179, Shared00.fact188, Shared00.fact190, Shared00.fact206, Shared00.fact204, fact212, fact213, fact195, fact215, Shared00.fact209, Shared00.fact199, Shared00.fact198, Shared00.fact195, Shared00.fact196, Shared00.fact197, Shared00.fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true Shared00.fact185) (dec_true Shared00.fact184) (dec_true Shared00.fact205) (dec_false fact208) (dec_false fact209) (dec_false Shared00.fact207) (dec_false Shared00.fact212) (dec_false Shared00.fact213) (dec_false Shared00.fact215) (dec_false Shared00.fact210) (dec_false Shared00.fact200) (dec_false Shared00.fact208) (dec_true Shared00.fact194) (dec_true Shared00.fact183) (dec_false Shared00.fact201) (dec_false Shared00.fact179) (dec_true Shared00.fact188) (dec_true Shared00.fact190) (dec_false Shared00.fact206) (dec_false Shared00.fact204) (dec_false fact212) (dec_false fact213) (dec_false fact195) (dec_false fact215) (dec_true Shared00.fact209) (dec_false Shared00.fact199) (dec_false Shared00.fact198) (dec_true Shared00.fact195) (dec_true Shared00.fact196) (dec_true Shared00.fact197) (dec_true Shared00.fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨Shared00.fact177, Shared00.fact211⟩, realises154⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact217, fact218, fact219, fact220, fact223, fact222, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact245, fact244, fact246, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact223) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact245) (dec_false fact244) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_true fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact250, fact251⟩, realises156⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact253, fact254, Shared02.fact219, fact255, fact256, Shared02.fact238, Shared02.fact235, fact257, Shared02.fact210, Shared02.fact228, Shared02.fact213, fact258, fact259, fact260, fact261, Shared02.fact176, Shared02.fact199, Shared02.fact190, Shared02.fact224, Shared02.fact217, fact263, fact264, Shared02.fact200, fact265, Shared02.fact226, fact267, fact268, Shared02.fact211, Shared02.fact214, Shared02.fact205, Shared02.fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact253) (dec_false fact254) (dec_false Shared02.fact219) (dec_false fact255) (dec_false fact256) (dec_true Shared02.fact238) (dec_true Shared02.fact235) (dec_true fact257) (dec_true Shared02.fact210) (dec_false Shared02.fact228) (dec_false Shared02.fact213) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false Shared02.fact176) (dec_false Shared02.fact199) (dec_true Shared02.fact190) (dec_false Shared02.fact224) (dec_false Shared02.fact217) (dec_false fact263) (dec_false fact264) (dec_false Shared02.fact200) (dec_false fact265) (dec_false Shared02.fact226) (dec_true fact267) (dec_true fact268) (dec_true Shared02.fact211) (dec_true Shared02.fact214) (dec_true Shared02.fact205) (dec_true Shared02.fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared02.fact182, Shared02.fact231⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact296, fact297, fact298, fact299, fact300, fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact302, fact303⟩, realises167⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact304, fact306, Shared01.fact200, fact307, fact308, fact309, Shared01.fact209, fact312, fact310, fact313, Shared01.fact186, Shared01.fact203, Shared01.fact196, fact305, Shared01.fact182, Shared01.fact184, Shared01.fact199, Shared01.fact206, Shared01.fact201, Shared01.fact198, fact316, fact315, Shared01.fact191, fact314, Shared01.fact202, fact317, Shared01.fact183, Shared01.fact194, Shared01.fact195, Shared01.fact192, Shared01.fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact304) (dec_true fact306) (dec_true Shared01.fact200) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true Shared01.fact209) (dec_true fact312) (dec_true fact310) (dec_true fact313) (dec_true Shared01.fact186) (dec_true Shared01.fact203) (dec_true Shared01.fact196) (dec_true fact305) (dec_true Shared01.fact182) (dec_true Shared01.fact184) (dec_true Shared01.fact199) (dec_true Shared01.fact206) (dec_false Shared01.fact201) (dec_true Shared01.fact198) (dec_true fact316) (dec_true fact315) (dec_true Shared01.fact191) (dec_true fact314) (dec_true Shared01.fact202) (dec_true fact317) (dec_true Shared01.fact183) (dec_true Shared01.fact194) (dec_true Shared01.fact195) (dec_true Shared01.fact192) (dec_true Shared01.fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared01.fact187, Shared01.fact205⟩, realises190⟩
-- 0000000000001000110100000011111: sum(real-line, sum(one-point-space, one-point-compactification(discrete-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (¬(PreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), @OrderTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) := ⟨fact319, fact320, fact322, fact323, fact327, fact326, fact328, fact329, fact330, fact331, fact332, fact333, fact335, fact336, fact337, fact338, fact340, fact342, fact343, fact345, fact346, fact347, fact351, fact352, fact353, fact355, fact357, fact359, fact361, fact363, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  Core.mk_realises 2081099776 (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact327) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact340) (dec_true fact342) (dec_false fact343) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_true fact357) (dec_true fact359) (dec_true fact361) (dec_true fact363) (dec_true fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), inferInstance, ⟨fact367, fact369⟩, realises214⟩
-- 0000000000001000110100100011111: sum(real-line, sum(cantor-set, one-point-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) := ⟨fact371, fact372, fact374, fact375, fact379, fact378, fact380, fact381, fact382, fact383, fact384, fact385, fact387, fact388, fact389, fact390, fact392, fact394, fact395, fact397, fact398, fact399, fact401, fact402, fact403, fact405, fact407, fact409, fact411, fact413, fact415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  Core.mk_realises 2085294080 (dec_false fact371) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact379) (dec_false fact378) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact392) (dec_true fact394) (dec_false fact395) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact405) (dec_true fact407) (dec_true fact409) (dec_true fact411) (dec_true fact413) (dec_true fact415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), inferInstance, ⟨fact417, fact419⟩, realises215⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
