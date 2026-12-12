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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := ((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp2 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp3 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp4 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp5 := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)
private noncomputable abbrev sp6 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp7 := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp9 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp10 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp11 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private theorem fact0 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact286 Shared01.fact327 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℕ → unitInterval) := by
  have h5 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h7 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty (sp9) := by
  have h6 : Nonempty (ℕ → unitInterval) := condition1
  let : Nonempty (ℕ → unitInterval) := h6
  have h8 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  let : Nonempty TopologyByExample.RationalTangentDisc := h8
  have h4 : Nonempty (sp9) := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h10 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h10
private theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h9 : Nonempty (sp9) := condition3
  have _h11 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic67 _ _ _ Shared01.fact329 («conditional_rule.product-path-connected» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h14 : Nonempty (sp9) := condition3
  have _h15 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic67 _ _ _ Shared02.fact529 («conditional_rule.product-locally-connected» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic135 _ _ _ Shared03.fact349 Shared01.fact328 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h22 : Nonempty (sp9) := condition3
  have _h23 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact357 («conditional_rule.product-totally-path-disconnected» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h26 : Nonempty (sp9) := condition3
  have _h27 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact355 («conditional_rule.product-totally-disconnected» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h30 : Nonempty (sp9) := condition3
  have _h31 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact360 («conditional_rule.product-totally-separated» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h34 : Nonempty (sp9) := condition3
  have _h35 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact368 («conditional_rule.product-zero-dimensional» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h38 : Nonempty (sp9) := condition3
  have _h39 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact334 («conditional_rule.product-scattered» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(DiscreteTopology (sp0)) :=
  have _h42 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic42 _ _ Shared03.fact301 («conditional_rule.product-discrete-first-factor» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h45 : Nonempty (sp9) := condition3
  have _h46 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact330 («conditional_rule.product-punctiform-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h49 : Nonempty (sp9) := condition3
  have _h50 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact306 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(ContractibleSpace (sp0)) :=
  propLogic67 _ _ _ Shared01.fact330 («conditional_rule.product-contractible» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic136 _ _ _ Shared03.fact304 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(CompactSpace (sp0)) :=
  have _h57 : Nonempty (sp9) := condition3
  have _h58 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact273 («conditional_rule.product-compact» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(LocallyCompactSpace (sp0)) :=
  have _h61 : Nonempty (sp9) := condition3
  have _h62 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact312 («conditional_rule.product-locally-compact-factors» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact348 Shared02.fact540 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic107 _ _ _ Shared03.fact323 Shared01.fact342 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic69 _ _ _ Shared03.fact310 («conditional_rule.product-has-isolated-point» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h72 : Nonempty (sp9) := condition3
  have _h73 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared03.fact363 («conditional_rule.product-weakly-locally-compact» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic137 _ _ _ fact24 fact22 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact26 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact27 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared03.fact342 Shared02.fact536 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact28 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared03.fact352 Shared01.fact91 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ _ _ fact21 fact27 fact28 fact20 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact30 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h87 : Nonempty (sp9) := condition3
  have _h88 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact332 («conditional_rule.product-rigid-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h92 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h91 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) Shared01.fact327 Shared02.fact529 h92
  exact h91
private theorem fact33 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h93 : Nonempty (sp9) := condition3
  have _h94 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic268 _ _ _ _ _ Shared02.fact524 fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  have _h98 : Nonempty (ℕ → unitInterval) := condition1
  have _h99 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic151 _ _ _ Shared03.fact356 Shared00.fact379 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h101 : Nonempty (sp9) := condition3
  have _h102 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ fact34 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h105 : Nonempty (sp9) := condition3
  have _h106 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact297 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h109 : Nonempty (sp9) := condition3
  have _h110 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact302 («conditional_rule.product-finite-dimensional-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h113 : Nonempty (sp9) := condition3
  have _h114 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact294 («conditional_rule.product-countable-dimensional-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h117 : Nonempty (sp9) := condition3
  have _h118 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic136 _ _ _ Shared03.fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact280 Shared02.fact526 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact345 Shared02.fact538 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp9)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : ¬(PreconnectedSpace (sp10)) :=
  have _h125 : Nonempty (ℕ → unitInterval) := condition1
  have _h126 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact43 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h129 : Nonempty (ℕ → unitInterval) := condition1
  have _h130 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact44 : LocallyConnectedSpace (sp10) :=
  propLogic63 _ _ _ Shared03.fact315 Shared03.fact318 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact45 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact46 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic38 _ _ _ Shared03.fact305 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact47 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact48 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact356 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact49 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact354 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact50 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact359 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact367 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact333 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact53 : ¬(DiscreteTopology (sp10)) :=
  propLogic38 _ _ _ Shared03.fact300 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact329 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact55 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact56 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact57 : ¬(CompactSpace (sp10)) :=
  propLogic48 _ _ _ Shared03.fact270 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact58 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic48 _ _ _ Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact59 : SigmaCompactSpace (sp10) :=
  propLogic63 _ _ _ Shared03.fact346 Shared03.fact347 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact60 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact321 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact61 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic52 _ _ _ Shared03.fact309 Shared00.fact369 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h169 : Nonempty (ℕ → unitInterval) := condition1
  have _h170 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic225 _ _ _ _ _ Shared00.fact121 Shared03.fact311 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact64 : SecondCountableTopology (sp10) :=
  propLogic63 _ _ _ Shared03.fact337 Shared03.fact341 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact65 : T2Space (sp10) :=
  propLogic63 _ _ _ Shared03.fact350 Shared03.fact351 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic50 _ _ _ _ _ fact59 fact64 fact65 fact58 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp10)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact331 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact69 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic38 _ _ _ Shared00.fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h187 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h184 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact64 fact69 h187
  exact h184
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact296 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact72 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact295 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact73 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact293 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact74 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact361 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic63 _ _ _ Shared03.fact278 Shared03.fact279 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic63 _ _ _ Shared03.fact344 Shared03.fact340 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact286 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact327 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty TopologyByExample.CombSpace := by
  have h206 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h206
private theorem fact80 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h205 : Nonempty (sp9) := condition3
  have _h207 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic67 _ _ _ Shared03.fact24 («conditional_rule.product-locally-connected» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic135 _ _ _ Shared03.fact349 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h214 : Nonempty (sp9) := condition3
  have _h215 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic67 _ _ _ Shared03.fact42 («conditional_rule.product-totally-path-disconnected» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h218 : Nonempty (sp9) := condition3
  have _h219 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic67 _ _ _ Shared03.fact37 («conditional_rule.product-totally-disconnected» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h222 : Nonempty (sp9) := condition3
  have _h223 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic67 _ _ _ Shared03.fact43 («conditional_rule.product-totally-separated» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h226 : Nonempty (sp9) := condition3
  have _h227 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic67 _ _ _ Shared03.fact45 («conditional_rule.product-zero-dimensional» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h230 : Nonempty (sp9) := condition3
  have _h231 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic67 _ _ _ Shared03.fact40 («conditional_rule.product-scattered» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(DiscreteTopology (sp2)) :=
  have _h234 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic42 _ _ Shared03.fact301 («conditional_rule.product-discrete-first-factor» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h237 : Nonempty (sp9) := condition3
  have _h238 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic108 _ _ _ Shared03.fact38 («conditional_rule.product-punctiform-reflects» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact90 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h241 : Nonempty (sp9) := condition3
  have _h242 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic136 _ _ _ Shared03.fact306 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact92 : ContractibleSpace (sp9) :=
  propLogic63 _ _ _ Shared00.fact100 fact91 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact93 : ContractibleSpace (sp2) :=
  propLogic68 _ _ _ fact92 Shared03.fact7 («conditional_rule.product-contractible» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic136 _ _ _ Shared03.fact304 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact95 : ¬(CompactSpace (sp2)) :=
  have _h251 : Nonempty (sp9) := condition3
  have _h252 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic69 _ _ _ Shared03.fact273 («conditional_rule.product-compact» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(LocallyCompactSpace (sp2)) :=
  have _h255 : Nonempty (sp9) := condition3
  have _h256 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic136 _ _ _ Shared03.fact312 («conditional_rule.product-locally-compact-factors» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact97 : SigmaCompactSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact348 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic107 _ _ _ Shared03.fact323 Shared03.fact35 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic67 _ _ _ Shared03.fact28 («conditional_rule.product-has-isolated-point» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h266 : Nonempty (sp9) := condition3
  have _h267 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic69 _ _ _ Shared03.fact363 («conditional_rule.product-weakly-locally-compact» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic137 _ _ _ fact100 fact98 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact102 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact103 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ Shared03.fact342 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : T2Space (sp2) :=
  propLogic1 _ _ _ Shared03.fact352 Shared03.fact16 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ _ _ fact97 fact103 fact104 fact96 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h281 : Nonempty (sp9) := condition3
  have _h282 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic108 _ _ _ Shared03.fact39 («conditional_rule.product-rigid-reflects» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h285 : Nonempty (sp9) := condition3
  have _h286 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic268 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h289 : Nonempty (sp9) := condition3
  have _h290 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic135 _ _ _ Shared03.fact357 Shared03.fact42 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h293 : Nonempty (sp9) := condition3
  have _h294 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic136 _ _ _ Shared03.fact297 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h297 : Nonempty (sp9) := condition3
  have _h298 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic136 _ _ _ Shared03.fact302 («conditional_rule.product-finite-dimensional-reflects» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h301 : Nonempty (sp9) := condition3
  have _h302 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic136 _ _ _ Shared03.fact294 («conditional_rule.product-countable-dimensional-reflects» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h305 : Nonempty (sp9) := condition3
  have _h306 : Nonempty TopologyByExample.CombSpace := condition79
  propLogic136 _ _ _ Shared03.fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact280 Shared03.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact345 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp9)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic151 _ _ _ Shared00.fact140 Shared00.fact368 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact117 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic137 _ _ _ Shared03.fact363 Shared03.fact323 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp9)) (h2 := h2))
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact120 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic50 _ _ _ _ _ Shared03.fact348 Shared03.fact342 Shared03.fact352 Shared03.fact312 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp9)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact122 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h325 : Nonempty (ℕ → unitInterval) := condition1
  have _h326 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic161 _ _ _ _ _ Shared00.fact92 Shared00.fact118 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty (sp10) := by
  have h330 : Nonempty (ℕ → unitInterval) := condition1
  let : Nonempty (ℕ → unitInterval) := h330
  have h329 : Nonempty (sp10) := inferInstance
  exact h329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nonempty Bool := by
  have h333 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h333
  have h332 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h333
    exact (inferInstance))
  exact h332
private theorem fact125 : ¬(PreconnectedSpace (sp5)) :=
  have _h331 : Nonempty (sp10) := condition123
  have _h334 : Nonempty Bool := condition124
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := (Bool)))
private theorem fact126 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h337 : Nonempty (sp10) := condition123
  have _h338 : Nonempty Bool := condition124
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (sp10)) (Y := (Bool)))
private theorem fact127 : LocallyConnectedSpace (sp5) :=
  propLogic68 _ _ _ fact44 Shared01.fact226 («conditional_rule.sum-locally-connected» (X := (sp10)) (Y := (Bool)))
private theorem fact128 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact129 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic69 _ _ _ fact46 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp10)) (Y := (Bool)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact131 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ fact48 («conditional_rule.sum-totally-path-disconnected» (X := (sp10)) (Y := (Bool)))
private theorem fact132 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ fact49 («conditional_rule.sum-totally-disconnected» (X := (sp10)) (Y := (Bool)))
private theorem fact133 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic69 _ _ _ fact50 («conditional_rule.sum-totally-separated» (X := (sp10)) (Y := (Bool)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic69 _ _ _ fact52 («conditional_rule.sum-scattered» (X := (sp10)) (Y := (Bool)))
private theorem fact136 : ¬(DiscreteTopology (sp5)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-discrete» (X := (sp10)) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic69 _ _ _ fact54 («conditional_rule.sum-punctiform» (X := (sp10)) (Y := (Bool)))
private theorem fact138 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact139 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact140 : ¬(CompactSpace (sp5)) :=
  propLogic69 _ _ _ fact57 («conditional_rule.sum-compact» (X := (sp10)) (Y := (Bool)))
private theorem fact141 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic69 _ _ _ fact58 («conditional_rule.sum-locally-compact» (X := (sp10)) (Y := (Bool)))
private theorem fact142 : SigmaCompactSpace (sp5) :=
  propLogic68 _ _ _ fact59 Shared03.fact421 («conditional_rule.sum-sigma-compact» (X := (sp10)) (Y := (Bool)))
private theorem fact143 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic67 _ _ _ Shared01.fact229 («conditional_rule.sum-nowhere-locally-compact» (X := (sp10)) (Y := (Bool)))
private theorem fact144 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic134 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp10)) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h377 : Nonempty (sp10) := condition123
  have _h378 : Nonempty Bool := condition124
  propLogic190 _ _ _ _ _ fact49 Shared02.fact394 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp10)) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ fact76 Shared03.fact417 fact61 Shared03.fact395 fact66 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp10)) (Y := (Bool)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic108 _ _ _ Shared01.fact230 («conditional_rule.sum-not-rigid-clauses» (X := (sp10)) (Y := (Bool)))
private theorem fact150 : SecondCountableTopology (sp5) :=
  propLogic68 _ _ _ fact64 Shared03.fact416 («conditional_rule.sum-second-countable» (X := (sp10)) (Y := (Bool)))
private theorem fact151 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic69 _ _ _ fact69 («conditional_rule.sum-embeddable-in-real-line» (X := (sp10)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h393 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h388 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact150 fact151 h393
  exact h388
private theorem fact153 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic69 _ _ _ fact71 («conditional_rule.sum-dim-at-most-one» (X := (sp10)) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact72 («conditional_rule.sum-finite-dimensional» (X := (sp10)) (Y := (Bool)))
private theorem fact155 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact73 («conditional_rule.sum-countable-dimensional» (X := (sp10)) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact74 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp10)) (Y := (Bool)))
private theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic68 _ _ _ fact75 Shared03.fact396 («conditional_rule.sum-completely-metrizable» (X := (sp10)) (Y := (Bool)))
private theorem fact158 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic68 _ _ _ fact76 Shared03.fact417 («conditional_rule.sum-separable» (X := (sp10)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition159 : Nonempty ℕ := by
  have h408 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h408
  have h407 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h408
    exact (inferInstance))
  exact h407
private theorem fact160 : ¬(PreconnectedSpace (sp11)) :=
  have _h409 : Nonempty ℕ := condition159
  have _h410 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic38 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h413 : Nonempty ℕ := condition159
  have _h414 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic38 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : LocallyConnectedSpace (sp11) :=
  propLogic33 _ _ _ Shared03.fact94 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic151 _ _ _ Shared02.fact11 Shared00.fact368 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp11)))
private theorem fact165 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h423 : Nonempty ℕ := condition159
  have _h424 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic48 _ _ _ Shared00.fact379 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TotallyDisconnectedSpace (sp11)) :=
  have _h427 : Nonempty ℕ := condition159
  have _h428 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic48 _ _ _ Shared00.fact385 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : ¬(TotallySeparatedSpace (sp11)) :=
  have _h431 : Nonempty ℕ := condition159
  have _h432 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic48 _ _ _ Shared00.fact386 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h435 : Nonempty ℕ := condition159
  have _h436 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic48 _ _ _ Shared00.fact388 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  have _h439 : Nonempty ℕ := condition159
  have _h440 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic48 _ _ _ Shared00.fact382 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : ¬(DiscreteTopology (sp11)) :=
  have _h443 : Nonempty ℕ := condition159
  propLogic42 _ _ Shared00.fact359 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  have _h446 : Nonempty ℕ := condition159
  have _h447 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic35 _ _ _ Shared00.fact380 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  have _h450 : Nonempty ℕ := condition159
  have _h451 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic35 _ _ _ Shared00.fact363 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(ContractibleSpace (sp11)) :=
  propLogic38 _ _ _ Shared02.fact15 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic54 _ _ _ Shared02.fact33 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : ¬(CompactSpace (sp11)) :=
  have _h458 : Nonempty ℕ := condition159
  have _h459 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic38 _ _ _ Shared03.fact106 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(LocallyCompactSpace (sp11)) :=
  have _h462 : Nonempty ℕ := condition159
  have _h463 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic35 _ _ _ Shared03.fact311 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : SigmaCompactSpace (sp11) :=
  propLogic33 _ _ _ Shared03.fact451 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic52 _ _ _ Shared03.fact443 Shared03.fact322 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic48 _ _ _ Shared00.fact369 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h472 : Nonempty ℕ := condition159
  have _h473 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact446 Shared03.fact285 fact180 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact183 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  have _h478 : Nonempty ℕ := condition159
  have _h479 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic40 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact446 Shared03.fact131 Shared03.fact285 Shared03.fact341 fact180 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact185 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  have _h484 : Nonempty ℕ := condition159
  have _h485 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic54 _ _ _ Shared03.fact128 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : SecondCountableTopology (sp11) :=
  propLogic33 _ _ _ Shared03.fact436 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  have _h491 : Nonempty ℕ := condition159
  have _h492 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic35 _ _ _ Shared00.fact360 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h494 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h487 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact186 fact187 h494
  exact h487
private theorem fact189 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  have _h496 : Nonempty ℕ := condition159
  have _h497 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  propLogic35 _ _ _ Shared00.fact358 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic210 _ _ _ _ _ _ _ _ Shared03.fact85 Shared00.fact361 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic33 _ _ _ Shared03.fact100 Shared00.fact357 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : NormalSpace (sp11) :=
  have _h505 : Nonempty ℕ := condition159
  propLogic211 _ _ _ Shared03.fact85 Shared00.fact377 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic17 _ _ _ fact192 fact190 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp11)))
private theorem fact194 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic33 _ _ _ Shared03.fact424 Shared03.fact279 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic33 _ _ _ Shared03.fact131 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic98 _ _ _ Shared03.fact316 Shared00.fact359 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared00.fact363 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h521 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h520 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic97 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact285 Shared03.fact340 Shared00.fact360 h521
  exact h520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty (ℕ → Bool) := by
  have h524 : Nonempty (ℕ → Bool) := inferInstance
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty TopologyByExample.MetricFan := by
  have h526 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := by
  have h525 : Nonempty (ℕ → Bool) := condition201
  let : Nonempty (ℕ → Bool) := h525
  have h527 : Nonempty TopologyByExample.MetricFan := condition202
  let : Nonempty TopologyByExample.MetricFan := h527
  have h523 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  exact h523
private theorem fact204 : ¬(PreconnectedSpace (sp1)) :=
  have _h528 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition203
  have _h529 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h532 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition203
  have _h533 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact206 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact328 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact207 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact208 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic67 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact209 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact208 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact210 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact349 Shared02.fact542 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact211 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact348 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact350 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact340 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(DiscreteTopology (sp1)) :=
  propLogic69 _ _ _ Shared00.fact325 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact343 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact218 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact219 : ¬(CompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact300 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact316 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : SigmaCompactSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact308 Shared02.fact540 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact337 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic107 _ _ _ Shared00.fact327 Shared02.fact531 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition224 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h573 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h573
private theorem fact225 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h572 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition203
  have _h574 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact345 Shared01.fact327 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact227 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h579 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition203
  have _h580 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact342 Shared02.fact538 Shared00.fact345 Shared01.fact327 Shared00.fact317 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact229 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic136 _ _ _ Shared00.fact339 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : SecondCountableTopology (sp1) :=
  propLogic68 _ _ _ Shared00.fact311 Shared02.fact536 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic67 _ _ _ Shared01.fact337 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h591 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h586 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact230 fact231 h591
  exact h586
private theorem fact233 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact324 Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact326 Shared01.fact334 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact319 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact350 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact305 Shared02.fact526 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic68 _ _ _ Shared00.fact342 Shared02.fact538 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition239 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h606 : Nonempty (ℕ → Bool) := condition201
  let : Nonempty (ℕ → Bool) := h606
  have h607 : Nonempty ℕ := condition159
  let : Nonempty ℕ := h607
  have h605 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h605
private theorem fact240 : ¬(PreconnectedSpace (sp6)) :=
  have _h608 : Nonempty ((ℕ → Bool) × (ℕ)) := condition239
  have _h609 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h612 : Nonempty ((ℕ → Bool) × (ℕ)) := condition239
  have _h613 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact377 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact244 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic67 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact246 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic67 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic67 _ _ _ Shared01.fact348 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic67 _ _ _ Shared01.fact350 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact386 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(DiscreteTopology (sp6)) :=
  propLogic69 _ _ _ Shared02.fact348 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic67 _ _ _ Shared01.fact343 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact253 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact254 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact382 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h642 : Nonempty ((ℕ → Bool) × (ℕ)) := condition239
  have _h643 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact396 Shared01.fact327 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact257 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h648 : Nonempty ((ℕ → Bool) × (ℕ)) := condition239
  have _h649 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic271 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact389 Shared02.fact538 Shared02.fact396 Shared01.fact327 Shared01.fact332 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact259 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic136 _ _ _ Shared02.fact384 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic67 _ _ _ Shared01.fact337 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h658 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h655 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) Shared02.fact537 fact260 h658
  exact h655
private theorem fact262 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic68 _ _ _ Shared02.fact345 Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic68 _ _ _ Shared02.fact359 Shared01.fact334 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic68 _ _ _ Shared02.fact336 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic68 _ _ _ Shared02.fact400 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : ¬(PreconnectedSpace (sp8)) :=
  have _h668 : Nonempty (ℕ → Bool) := condition201
  have _h669 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h672 : Nonempty (ℕ → Bool) := condition201
  have _h673 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic38 _ _ _ Shared03.fact413 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact270 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic48 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact270 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact272 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic48 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic48 _ _ _ Shared01.fact348 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic48 _ _ _ Shared01.fact350 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact385 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(DiscreteTopology (sp8)) :=
  propLogic38 _ _ _ Shared02.fact347 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact277 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact278 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact279 : CompactSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact393 Shared02.fact524 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact280 : SigmaCompactSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact420 Shared02.fact540 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h702 : Nonempty (ℕ → Bool) := condition201
  have _h703 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic269 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact395 Shared01.fact327 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact283 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h708 : Nonempty (ℕ → Bool) := condition201
  have _h709 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic270 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact418 Shared02.fact538 Shared02.fact395 Shared01.fact327 Shared01.fact332 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact285 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic54 _ _ _ Shared02.fact383 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact286 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic228 _ _ _ _ _ Shared03.fact393 Shared02.fact524 fact32 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic48 _ _ _ Shared01.fact337 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact507 Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact510 Shared01.fact334 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact334 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact520 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(PreconnectedSpace (sp3)) :=
  have _h728 : Nonempty TopologyByExample.MetricFan := condition202
  have _h729 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h732 : Nonempty TopologyByExample.MetricFan := condition202
  have _h733 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic69 _ _ _ Shared02.fact310 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact296 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic67 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact298 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact318 Shared02.fact542 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact348 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact350 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact346 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : ¬(DiscreteTopology (sp3)) :=
  propLogic69 _ _ _ Shared02.fact298 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact343 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact306 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact307 : ¬(CompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared02.fact285 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared02.fact279 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : SigmaCompactSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact315 Shared02.fact540 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared02.fact311 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic189 _ _ _ Shared02.fact307 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h772 : Nonempty TopologyByExample.MetricFan := condition202
  have _h773 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact317 Shared01.fact327 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact314 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic219 _ _ _ _ _ _ _ Shared02.fact300 Shared02.fact536 Shared02.fact286 Shared02.fact298 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact316 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic136 _ _ _ Shared02.fact313 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : SecondCountableTopology (sp3) :=
  propLogic68 _ _ _ Shared02.fact300 Shared02.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact318 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic67 _ _ _ Shared01.fact337 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h788 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h783 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact317 fact318 h788
  exact h783
private theorem fact320 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact297 Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact304 Shared01.fact334 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact293 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact319 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact288 Shared02.fact526 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic68 _ _ _ Shared02.fact314 Shared02.fact538 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition326 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h803 : Nonempty ℕ := condition159
  let : Nonempty ℕ := h803
  have h802 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h802
private theorem fact327 : ¬(PreconnectedSpace (sp4)) :=
  have _h804 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition326
  have _h805 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h808 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition326
  have _h809 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact529 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact327 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact331 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic67 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact332 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact331 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact333 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact457 Shared02.fact542 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact334 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact348 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact350 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact346 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : ¬(DiscreteTopology (sp4)) :=
  propLogic67 _ _ _ Shared02.fact530 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact343 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact340 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact328 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact341 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact327 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact342 : ¬(CompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact343 : LocallyCompactSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact440 Shared02.fact534 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : SigmaCompactSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact452 Shared02.fact540 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact342 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact346 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic189 _ _ _ Shared03.fact434 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h848 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition326
  have _h849 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition224
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact453 Shared01.fact327 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact349 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic219 _ _ _ _ _ _ _ Shared03.fact437 Shared02.fact536 Shared03.fact449 Shared03.fact428 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact348 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact351 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic108 _ _ _ Shared01.fact344 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact352 : SecondCountableTopology (sp4) :=
  propLogic68 _ _ _ Shared03.fact437 Shared02.fact536 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact353 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic67 _ _ _ Shared01.fact337 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h864 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h859 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact352 fact353 h864
  exact h859
private theorem fact355 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact427 Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact356 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact430 Shared01.fact334 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact357 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact426 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact459 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact425 Shared02.fact526 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact360 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic68 _ _ _ Shared03.fact450 Shared02.fact538 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : T1Space (sp7) :=
  propLogic68 _ _ _ Shared03.fact112 Shared01.fact345 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact362 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic189 _ _ _ Shared03.fact120 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : ¬(DiscreteTopology (sp7)) :=
  propLogic69 _ _ _ Shared03.fact107 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact364 : ¬(Subsingleton (sp7)) :=
  propLogic7 _ _ fact363 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact365 : ¬(PreconnectedSpace (sp7)) :=
  propLogic253 _ _ _ _ fact361 fact362 fact364 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp7)))
private theorem fact366 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact113 Shared02.fact542 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact367 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic105 _ _ _ fact366 fact364 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp7)))
private theorem fact368 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : CompactSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact84 Shared02.fact524 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact370 : NormalSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact125 Shared01.fact340 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h904 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h903 : CompletelyNormalSpace ℕ := propLogic3 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) Shared00.fact71 h904
    exact h903
private theorem fact372 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic109 _ _ fact371 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact373 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic42 _ _ fact372 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact374 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic284 _ _ _ _ _ Shared03.fact84 Shared03.fact136 Shared03.fact108 fact373 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact375 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact376 : ¬(TopologyByExample.StronglyConnectedSpace (sp7)) :=
  propLogic136 _ _ _ fact375 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic246 _ _ _ _ fact369 fact370 fact376 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp7)))
private theorem fact378 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic67 _ _ _ Shared01.fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact379 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact378 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact380 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact348 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact350 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact383 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact346 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact384 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic67 _ _ _ Shared01.fact343 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact385 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact114 («conditional_rule.sum-finitely-generated-homology» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : ¬(TopologyByExample.AcyclicSpace (sp7)) :=
  propLogic6 _ _ fact385 (fun _ ↦ «conditional_rule.acyclic-implies-finitely-generated-homology» (X := (sp7)))
private theorem fact387 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (sp7)))
private theorem fact388 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact365 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact389 : LocallyCompactSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact122 Shared02.fact534 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact390 : SigmaCompactSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact133 Shared02.fact540 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact391 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact119 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact392 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic254 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact120 Shared02.fact530 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact393 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact392 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact394 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic219 _ _ _ _ _ _ _ Shared03.fact130 Shared02.fact536 Shared03.fact118 Shared03.fact107 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact396 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic136 _ _ _ Shared03.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact397 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact84 Shared02.fact524 fact32 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact398 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic67 _ _ _ Shared01.fact337 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact399 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact104 Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact400 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact110 Shared01.fact334 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact401 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact101 Shared01.fact335 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact402 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact143 Shared01.fact349 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact403 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact90 Shared02.fact526 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact404 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic68 _ _ _ Shared03.fact132 Shared02.fact538 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition405 : Nonempty ℝ := by
  have h966 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h966
private theorem fact406 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h967 : Nonempty ℝ := condition405
  have _h968 : Nonempty ℝ := condition405
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact407 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h971 : Nonempty ℝ := condition405
  have _h972 : Nonempty ℝ := condition405
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact408 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact409 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic19 _ _ _ Shared02.fact491 Shared02.fact495 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact410 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ Shared00.fact420 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact411 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact412 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact413 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ Shared03.fact266 Shared03.fact266 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact414 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact415 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact416 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact417 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic197 _ _ Shared00.fact419 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact418 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic105 _ _ _ Shared02.fact489 Shared02.fact485 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact419 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic7 _ _ fact418 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact420 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
private theorem fact421 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h997 : Nonempty ℝ := condition405
  have _h998 : Nonempty (ℕ → Bool) := condition201
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact422 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h1001 : Nonempty ℝ := condition405
  have _h1002 : Nonempty (ℕ → Bool) := condition201
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact423 : ¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ Shared03.fact413 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact424 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact421 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact425 : T1Space ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact490 Shared02.fact356 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact426 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic38 _ _ _ Shared02.fact494 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact427 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic19 _ _ _ fact425 fact426 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact428 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic38 _ _ _ Shared02.fact492 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact429 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic38 _ _ _ Shared02.fact496 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact430 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic38 _ _ _ Shared02.fact502 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact431 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ Shared02.fact385 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact432 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ Shared02.fact347 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact433 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic38 _ _ _ Shared02.fact485 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact434 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact472 Shared02.fact360 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact435 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact422 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact436 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact421 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact437 : ¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic38 _ _ _ Shared02.fact460 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact438 : LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact481 Shared03.fact409 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact439 : SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared03.fact266 Shared03.fact420 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact440 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ Shared02.fact379 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact441 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic52 _ _ _ Shared03.fact250 Shared02.fact366 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact442 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h1043 : Nonempty ℝ := condition405
  have _h1044 : Nonempty (ℕ → Bool) := condition201
  propLogic202 _ _ _ Shared03.fact253 Shared03.fact413 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact443 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact442 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact444 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared00.fact399 Shared03.fact400 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact445 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact443 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact446 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ Shared02.fact383 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact447 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h1055 : Nonempty (ℕ → Bool) := condition201
  propLogic188 _ _ _ _ _ Shared03.fact245 Shared03.fact243 Shared03.fact393 Shared02.fact460 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact448 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared03.fact235 Shared02.fact333 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact449 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact466 Shared02.fact507 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact450 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact470 Shared02.fact510 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact451 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared03.fact236 Shared02.fact334 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact452 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact499 Shared02.fact520 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact453 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared03.fact233 Shared03.fact397 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact454 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared03.fact263 Shared03.fact418 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ → Bool)))
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact25, fact26, fact29, fact30, fact31, fact33, fact35, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact40, fact41⟩, realises10⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact46, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact66, fact67, fact68, fact70, fact69, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact46) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact70) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact75, fact76⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact77, fact78, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact101, fact102, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact77) (dec_true fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact114, fact115⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared03.fact286, Shared03.fact327, Shared03.fact319, fact116, fact117, Shared03.fact357, Shared03.fact355, Shared03.fact360, Shared03.fact368, Shared03.fact334, Shared03.fact301, Shared03.fact330, Shared03.fact306, fact92, Shared03.fact304, Shared03.fact273, Shared03.fact312, Shared03.fact348, Shared03.fact323, Shared03.fact310, fact118, fact119, fact120, fact121, Shared03.fact332, fact122, fact34, Shared03.fact297, Shared03.fact302, Shared03.fact294, Shared03.fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared03.fact286) (dec_true Shared03.fact327) (dec_true Shared03.fact319) (dec_false fact116) (dec_false fact117) (dec_false Shared03.fact357) (dec_false Shared03.fact355) (dec_false Shared03.fact360) (dec_false Shared03.fact368) (dec_false Shared03.fact334) (dec_false Shared03.fact301) (dec_false Shared03.fact330) (dec_false Shared03.fact306) (dec_true fact92) (dec_false Shared03.fact304) (dec_false Shared03.fact273) (dec_false Shared03.fact312) (dec_true Shared03.fact348) (dec_false Shared03.fact323) (dec_false Shared03.fact310) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false Shared03.fact332) (dec_false fact122) (dec_false fact34) (dec_false Shared03.fact297) (dec_false Shared03.fact302) (dec_false Shared03.fact294) (dec_false Shared03.fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared03.fact280, Shared03.fact345⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact125, fact126, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact129, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact152, fact151, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact129) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact152) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact157, fact158⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact181, fact182, fact183, fact184, fact185, fact188, fact187, fact189, fact190, fact191, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact188) (dec_false fact187) (dec_false fact189) (dec_true fact190) (dec_true fact191) (dec_true fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact194, fact195⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact285, Shared03.fact284, Shared03.fact318, fact196, fact197, Shared00.fact379, Shared00.fact385, Shared00.fact386, Shared00.fact388, Shared00.fact382, Shared00.fact359, Shared00.fact380, Shared00.fact363, fact91, Shared03.fact303, Shared03.fact270, Shared03.fact311, Shared03.fact347, Shared03.fact322, Shared00.fact369, fact180, fact198, Shared03.fact339, fact199, Shared00.fact381, fact200, Shared00.fact360, Shared00.fact358, Shared00.fact361, Shared00.fact357, Shared00.fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact285) (dec_true Shared03.fact284) (dec_true Shared03.fact318) (dec_false fact196) (dec_false fact197) (dec_false Shared00.fact379) (dec_false Shared00.fact385) (dec_false Shared00.fact386) (dec_false Shared00.fact388) (dec_false Shared00.fact382) (dec_false Shared00.fact359) (dec_false Shared00.fact380) (dec_false Shared00.fact363) (dec_true fact91) (dec_false Shared03.fact303) (dec_false Shared03.fact270) (dec_false Shared03.fact311) (dec_true Shared03.fact347) (dec_false Shared03.fact322) (dec_false Shared00.fact369) (dec_false fact180) (dec_false fact198) (dec_false Shared03.fact339) (dec_false fact199) (dec_false Shared00.fact381) (dec_false fact200) (dec_false Shared00.fact360) (dec_false Shared00.fact358) (dec_true Shared00.fact361) (dec_true Shared00.fact357) (dec_true Shared00.fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact279, Shared03.fact340⟩, realises73⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact204, fact205, fact206, fact207, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact208, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact225, fact226, fact227, fact228, fact229, fact232, fact231, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact208) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact232) (dec_false fact231) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact237, fact238⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact240, fact241, fact242, fact243, fact245, Shared02.fact543, fact246, fact247, fact248, fact249, fact250, fact251, fact244, fact252, fact253, Shared02.fact522, Shared02.fact535, Shared02.fact541, fact254, Shared02.fact532, fact255, fact256, fact257, fact258, fact259, fact261, fact260, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact245) (dec_true Shared02.fact543) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact244) (dec_false fact252) (dec_false fact253) (dec_false Shared02.fact522) (dec_true Shared02.fact535) (dec_true Shared02.fact541) (dec_false fact254) (dec_false Shared02.fact532) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact261) (dec_false fact260) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared02.fact527, Shared02.fact539⟩, realises112⟩
-- 0000010000000001110000000001111: sum(cantor-set, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact266, fact267, fact268, fact269, fact271, Shared01.fact439, fact272, fact273, fact274, fact275, fact276, Shared01.fact437, fact270, fact277, fact278, fact279, Shared01.fact435, fact280, Shared01.fact436, Shared01.fact434, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  Core.mk_realises 2013495328 (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact271) (dec_true Shared01.fact439) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false Shared01.fact437) (dec_false fact270) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_true Shared01.fact435) (dec_true fact280) (dec_false Shared01.fact436) (dec_false Shared01.fact434) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared01.fact433, Shared01.fact438⟩, realises116⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact292, fact293, fact294, fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact296, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact319, fact318, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact296) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact319) (dec_false fact318) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact324, fact325⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact327, fact328, fact329, fact330, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact331, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact354, fact353, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact331) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact354) (dec_false fact353) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact359, fact360⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact365, fact367, fact368, fact377, fact379, fact366, fact380, fact381, fact382, fact383, fact363, fact384, fact378, fact387, fact388, fact369, fact389, fact390, fact391, fact362, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact365) (dec_false fact367) (dec_false fact368) (dec_false fact377) (dec_false fact379) (dec_true fact366) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact363) (dec_false fact384) (dec_false fact378) (dec_false fact387) (dec_false fact388) (dec_true fact369) (dec_true fact389) (dec_true fact390) (dec_false fact391) (dec_true fact362) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact403, fact404⟩, realises139⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact406, fact407, Shared02.fact483, fact408, fact409, Shared02.fact495, Shared02.fact493, Shared02.fact497, Shared02.fact503, fact410, Shared02.fact468, Shared02.fact486, Shared02.fact473, fact411, fact412, Shared02.fact461, Shared02.fact482, fact413, Shared02.fact484, Shared02.fact478, fact416, fact415, Shared02.fact463, fact414, fact417, Shared02.fact480, Shared02.fact469, Shared02.fact467, Shared02.fact471, Shared02.fact465, Shared02.fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact406) (dec_false fact407) (dec_true Shared02.fact483) (dec_false fact408) (dec_false fact409) (dec_false Shared02.fact495) (dec_false Shared02.fact493) (dec_false Shared02.fact497) (dec_false Shared02.fact503) (dec_false fact410) (dec_false Shared02.fact468) (dec_false Shared02.fact486) (dec_true Shared02.fact473) (dec_false fact411) (dec_false fact412) (dec_false Shared02.fact461) (dec_true Shared02.fact482) (dec_true fact413) (dec_false Shared02.fact484) (dec_false Shared02.fact478) (dec_true fact416) (dec_true fact415) (dec_true Shared02.fact463) (dec_true fact414) (dec_false fact417) (dec_true Shared02.fact480) (dec_true Shared02.fact469) (dec_true Shared02.fact467) (dec_true Shared02.fact471) (dec_true Shared02.fact465) (dec_true Shared02.fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨Shared02.fact462, Shared02.fact487⟩, realises182⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact245, Shared03.fact244, Shared03.fact253, fact418, fact419, Shared02.fact494, Shared02.fact492, Shared02.fact496, Shared02.fact502, Shared00.fact420, Shared03.fact249, Shared02.fact485, Shared02.fact472, fact420, Shared03.fact246, Shared02.fact460, Shared02.fact481, Shared03.fact266, Shared02.fact144, Shared03.fact250, Shared03.fact243, Shared03.fact242, Shared00.fact399, Shared03.fact241, Shared00.fact419, Shared02.fact479, Shared03.fact235, Shared02.fact466, Shared02.fact470, Shared03.fact236, Shared02.fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact245) (dec_true Shared03.fact244) (dec_true Shared03.fact253) (dec_false fact418) (dec_false fact419) (dec_false Shared02.fact494) (dec_false Shared02.fact492) (dec_false Shared02.fact496) (dec_false Shared02.fact502) (dec_false Shared00.fact420) (dec_false Shared03.fact249) (dec_false Shared02.fact485) (dec_true Shared02.fact472) (dec_true fact420) (dec_false Shared03.fact246) (dec_false Shared02.fact460) (dec_true Shared02.fact481) (dec_true Shared03.fact266) (dec_false Shared02.fact144) (dec_false Shared03.fact250) (dec_true Shared03.fact243) (dec_true Shared03.fact242) (dec_true Shared00.fact399) (dec_true Shared03.fact241) (dec_false Shared00.fact419) (dec_true Shared02.fact479) (dec_true Shared03.fact235) (dec_true Shared02.fact466) (dec_true Shared02.fact470) (dec_true Shared03.fact236) (dec_true Shared02.fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact233, Shared03.fact263⟩, realises184⟩
-- 0000000000001000110000100011111: sum(real-line, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) := ⟨fact421, fact422, fact423, fact424, fact427, fact426, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  Core.mk_realises 2084769792 (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact427) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact453, fact454⟩, realises212⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
