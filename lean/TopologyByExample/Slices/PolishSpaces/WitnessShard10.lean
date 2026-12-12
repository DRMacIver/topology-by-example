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
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp2 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp3 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp4 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp5 := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp7 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp8 := (ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp9 := (ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp10 := (ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp11 := ((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)
private theorem fact0 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact361 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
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
private theorem condition3 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h6 : Nonempty (ℕ → unitInterval) := condition1
  let : Nonempty (ℕ → unitInterval) := h6
  have h8 : Nonempty TopologyByExample.RationalTangentDisc := condition2
  let : Nonempty TopologyByExample.RationalTangentDisc := h8
  have h4 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h10 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h10
private theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h9 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h11 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.product-path-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h14 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h15 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.product-locally-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic118 _ _ _ Shared00.fact392 Shared03.fact270 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h22 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h23 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact398 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h26 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h27 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact397 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h30 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h31 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact399 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h34 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h35 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact402 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h38 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h39 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact383 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(DiscreteTopology (sp0)) :=
  have _h42 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic48 _ _ Shared00.fact364 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h45 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h46 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact381 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h49 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h50 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact354 Shared00.fact395 Shared00.fact373 Shared03.fact272 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ Shared03.fact271 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact18 : ¬(ContractibleSpace (sp0)) :=
  propLogic68 _ _ _ fact17 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic119 _ _ _ Shared00.fact372 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(CompactSpace (sp0)) :=
  have _h59 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h60 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact358 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(LocallyCompactSpace (sp0)) :=
  have _h63 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h64 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact375 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact391 Shared03.fact277 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic72 _ _ _ Shared00.fact379 Shared03.fact268 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic69 _ _ _ Shared00.fact373 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h74 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h75 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic69 _ _ _ Shared00.fact401 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic121 _ _ _ fact25 fact23 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact27 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact28 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared00.fact388 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared00.fact396 Shared03.fact265 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic55 _ _ _ _ _ fact22 fact28 fact29 fact21 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h89 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h90 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact382 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h94 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h93 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) Shared03.fact250 Shared03.fact255 h94
  exact h93
private theorem fact34 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h95 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h96 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic237 _ _ _ _ _ Shared03.fact246 fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h99 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h100 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact369 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h103 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h104 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact363 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h107 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h108 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact370 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h111 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h112 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact362 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h115 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition3
  have _h116 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic119 _ _ _ Shared00.fact400 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact353 Shared03.fact249 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact41 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact389 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty ℝ := by
  have h124 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty (ℝ × ℝ) := by
  have h125 : Nonempty ℝ := condition42
  let : Nonempty ℝ := h125
  have h126 : Nonempty ℝ := condition42
  let : Nonempty ℝ := h126
  have h123 : Nonempty (ℝ × ℝ) := inferInstance
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty (ℕ → ℝ) := by
  have h128 : Nonempty (ℕ → ℝ) := inferInstance
  exact h128
private theorem fact45 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h127 : Nonempty (ℝ × ℝ) := condition43
  have _h129 : Nonempty (ℕ → ℝ) := condition44
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h132 : Nonempty (ℝ × ℝ) := condition43
  have _h133 : Nonempty (ℕ → ℝ) := condition44
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact47 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic59 _ _ _ Shared02.fact166 Shared02.fact224 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact48 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact49 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact457 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact50 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact51 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact478 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact52 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact476 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact53 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact480 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact54 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact494 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact55 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared02.fact182 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact56 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared02.fact153 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact57 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact465 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact58 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact59 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact60 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact436 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact61 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ Shared02.fact223 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact62 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ Shared02.fact231 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared02.fact175 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact64 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic52 _ _ _ Shared02.fact161 Shared02.fact221 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact65 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h172 : Nonempty (ℝ × ℝ) := condition43
  have _h173 : Nonempty (ℕ → ℝ) := condition44
  propLogic257 _ _ _ _ _ Shared03.fact460 Shared02.fact223 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact67 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic44 _ _ _ Shared03.fact440 Shared02.fact213 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact69 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic53 _ _ _ Shared02.fact179 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact70 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic59 _ _ _ Shared02.fact183 Shared02.fact229 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact71 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact451 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h188 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
  have h183 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) fact70 fact71 h188
  exact h183
private theorem fact73 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared03.fact448 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact74 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ Shared02.fact215 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact75 : ¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ Shared02.fact214 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact76 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ Shared02.fact234 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact77 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic59 _ _ _ Shared03.fact438 Shared02.fact211 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact78 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic59 _ _ _ Shared03.fact469 Shared02.fact230 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (ℕ → ℕ) := by
  have h202 : Nonempty (ℕ → ℕ) := inferInstance
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty TopologyByExample.PolCompactum := by
  have h204 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h204
private theorem fact81 : ¬(PreconnectedSpace (sp9)) :=
  have _h203 : Nonempty (ℕ → ℕ) := condition79
  have _h205 : Nonempty TopologyByExample.PolCompactum := condition80
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact82 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h208 : Nonempty (ℕ → ℕ) := condition79
  have _h209 : Nonempty TopologyByExample.PolCompactum := condition80
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact83 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact84 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact85 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic43 _ _ _ Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact86 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_totallyPathDisconnected
private theorem fact88 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic43 _ _ _ fact87 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact89 : ¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact90 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic43 _ _ _ fact89 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact91 : ¬(TotallySeparatedSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact92 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic43 _ _ _ fact91 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact93 : ¬(ZeroDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ Shared00.fact265 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic43 _ _ _ fact93 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact95 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact49 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact96 : ¬(DiscreteTopology (sp9)) :=
  propLogic51 _ _ _ Shared03.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact97 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact98 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic43 _ _ _ fact97 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact99 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact100 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact101 : ¬(CompactSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact102 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact103 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact104 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum) :=
  propLogic58 _ _ Shared00.fact275 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic43 _ _ _ fact104 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact106 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic60 _ _ _ Shared00.fact275 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h258 : Nonempty (ℕ → ℕ) := condition79
  have _h259 : Nonempty TopologyByExample.PolCompactum := condition80
  propLogic190 _ _ _ _ _ Shared03.fact39 fact89 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic76 _ _ _ _ _ _ _ _ _ _ Shared03.fact52 Shared00.fact266 Shared03.fact41 Shared00.fact276 Shared00.fact264 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic53 _ _ _ Shared03.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact112 : SecondCountableTopology (sp9) :=
  propLogic59 _ _ _ Shared03.fact24 Shared00.fact267 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact113 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) :=
  propLogic7 _ _ Shared00.fact265 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic43 _ _ _ fact113 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h276 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h269 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact112 fact114 h276
  exact h269
private theorem fact116 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic43 _ _ _ Shared00.fact270 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact117 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic43 _ _ _ Shared00.fact269 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact118 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic43 _ _ _ Shared00.fact265 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact119 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic59 _ _ _ Shared03.fact58 Shared00.fact277 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic59 _ _ _ Shared03.fact6 Shared00.fact263 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact121 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic59 _ _ _ Shared03.fact52 Shared00.fact266 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty ℕ := by
  have h292 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h292
  have h291 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h292
    exact (inferInstance))
  exact h291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h293 : Nonempty ℕ := condition122
  let : Nonempty ℕ := h293
  have h290 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h290
private theorem fact124 : ¬(PreconnectedSpace (sp7)) :=
  have _h294 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition123
  have _h295 : Nonempty TopologyByExample.PolCompactum := condition80
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h298 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition123
  have _h299 : Nonempty TopologyByExample.PolCompactum := condition80
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact126 : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_locallyConnected
private theorem fact127 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic68 _ _ _ fact126 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact128 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact129 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic68 _ _ _ Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact131 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic68 _ _ _ fact87 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact132 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic68 _ _ _ fact89 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact133 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic68 _ _ _ fact91 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ fact93 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact135 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum) :=
  propLogic12 _ _ _ Shared00.fact261 fact93 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact136 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic68 _ _ _ fact135 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact137 : ¬(DiscreteTopology TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact138 : ¬(DiscreteTopology (sp7)) :=
  propLogic68 _ _ _ fact137 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact139 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic68 _ _ _ fact97 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact140 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact124 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact142 : ¬(CompactSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact143 : LocallyCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact408 Shared00.fact276 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact144 : SigmaCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact423 Shared00.fact271 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact145 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic68 _ _ _ fact104 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact146 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic117 _ _ _ Shared00.fact275 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h342 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition123
  have _h343 : Nonempty TopologyByExample.PolCompactum := condition80
  propLogic206 _ _ _ _ _ Shared03.fact424 fact89 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact149 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic207 _ _ _ _ _ _ _ Shared03.fact397 Shared00.fact267 Shared03.fact418 Shared03.fact383 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact151 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_rigid
private theorem fact152 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic74 _ _ _ fact151 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact153 : SecondCountableTopology (sp7) :=
  propLogic67 _ _ _ Shared03.fact397 Shared00.fact267 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact154 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic68 _ _ _ fact113 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h358 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h353 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact153 fact154 h358
  exact h353
private theorem fact156 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic68 _ _ _ Shared00.fact270 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact157 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ Shared00.fact269 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact158 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ Shared00.fact265 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact159 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact435 Shared00.fact277 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact160 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact374 Shared00.fact263 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact161 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact420 Shared00.fact266 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact162 : ¬(Subsingleton TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact163 : ¬(PreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic242 _ _ _ _ Shared00.fact273 Shared00.fact275 fact162 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolCompactum)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact165 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic16 _ _ _ Shared00.fact272 fact87 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact166 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact167 : ¬(ContractibleSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact168 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact169 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic34 _ _ _ Shared00.fact275 fact137 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact170 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PolCompactum)))
private theorem fact171 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := by
  have h392 : (SecondCountableTopology TopologyByExample.PolCompactum) → (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) := by
    clear * -
    let X : Type _ := TopologyByExample.PolCompactum
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.PolCompactum := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
  have h391 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) (SecondCountableTopology TopologyByExample.PolCompactum) Shared00.fact267 fact113 h392
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty TopologyByExample.MetricFan := by
  have h395 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h395
private theorem fact174 : ¬(PreconnectedSpace (sp10)) :=
  have _h394 : Nonempty (ℝ × ℝ) := condition43
  have _h396 : Nonempty TopologyByExample.MetricFan := condition173
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact175 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h399 : Nonempty (ℝ × ℝ) := condition43
  have _h400 : Nonempty TopologyByExample.MetricFan := condition173
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact176 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic43 _ _ _ Shared03.fact164 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact177 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact178 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic51 _ _ _ Shared03.fact457 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact179 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact180 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic51 _ _ _ Shared03.fact478 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact181 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic51 _ _ _ Shared03.fact476 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact182 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic51 _ _ _ Shared03.fact480 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact183 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic51 _ _ _ Shared03.fact494 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic51 _ _ _ Shared02.fact182 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact185 : ¬(DiscreteTopology (sp10)) :=
  propLogic43 _ _ _ Shared03.fact152 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact186 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic51 _ _ _ Shared03.fact465 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact187 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact188 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact189 : ¬(CompactSpace (sp10)) :=
  propLogic43 _ _ _ Shared03.fact139 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact190 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic43 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact191 : SigmaCompactSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact473 Shared03.fact172 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact192 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic43 _ _ _ Shared03.fact165 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact193 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic60 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact194 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h439 : Nonempty (ℝ × ℝ) := condition43
  have _h440 : Nonempty TopologyByExample.MetricFan := condition173
  propLogic233 _ _ _ Shared02.fact166 Shared03.fact164 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact195 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic147 _ _ _ _ _ _ _ Shared02.fact183 Shared03.fact154 Shared03.fact140 Shared03.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact197 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact198 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact199 : SecondCountableTopology (sp10) :=
  propLogic59 _ _ _ Shared02.fact183 Shared03.fact154 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact200 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic51 _ _ _ Shared03.fact451 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h455 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h450 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact199 fact200 h455
  exact h450
private theorem fact202 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic51 _ _ _ Shared03.fact448 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact203 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact453 Shared03.fact158 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact204 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact444 Shared03.fact147 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact488 Shared03.fact177 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact438 Shared03.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact207 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic59 _ _ _ Shared03.fact469 Shared03.fact171 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := by
  have h470 : Nonempty (ℝ × ℝ) := condition43
  let : Nonempty (ℝ × ℝ) := h470
  have h469 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition209 : Nonempty Bool := by
  have h473 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h473
  have h472 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h473
    exact (inferInstance))
  exact h472
private theorem fact210 : ¬(PreconnectedSpace (sp11)) :=
  have _h471 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition208
  have _h474 : Nonempty Bool := condition209
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact211 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h477 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition208
  have _h478 : Nonempty Bool := condition209
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact212 : ¬(LocallyConnectedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact464 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact214 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  propLogic69 _ _ _ Shared03.fact458 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp11)))
private theorem fact216 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact479 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact217 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact477 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact218 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact481 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact495 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact468 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact221 : ¬(DiscreteTopology (sp11)) :=
  propLogic69 _ _ _ Shared03.fact450 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact222 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact466 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact223 : ¬(ContractibleSpace (sp11)) :=
  propLogic6 _ _ fact211 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact224 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact225 : ¬(CompactSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact437 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact226 : LocallyCompactSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact461 Shared03.fact349 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact227 : SigmaCompactSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact475 Shared02.fact71 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic68 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact229 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic117 _ _ _ Shared02.fact54 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h517 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition208
  have _h518 : Nonempty Bool := condition209
  propLogic148 _ _ _ Shared03.fact464 Shared02.fact59 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact232 : TopologyByExample.CountableDenseHomogeneousSpace (sp11) :=
  propLogic1 _ _ _ Shared03.fact443 Shared03.fact363 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact233 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic74 _ _ _ Shared02.fact68 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact235 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic59 _ _ _ Shared02.fact183 Shared03.fact489 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact236 : SecondCountableTopology (sp11) :=
  propLogic67 _ _ _ fact235 Shared03.fact359 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact237 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic69 _ _ _ Shared03.fact452 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h535 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h528 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact236 fact237 h535
  exact h528
private theorem fact239 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact449 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact240 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact456 Shared02.fact49 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact241 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact447 Shared02.fact47 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact242 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact493 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact439 Shared03.fact336 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact244 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic67 _ _ _ Shared03.fact470 Shared03.fact360 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact245 : ¬(PreconnectedSpace (sp8)) :=
  have _h549 : Nonempty (ℕ → ℕ) := condition79
  have _h550 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h553 : Nonempty (ℕ → ℕ) := condition79
  have _h554 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact249 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic43 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact249 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact251 : TopologyByExample.TotallyPathDisconnectedSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact57 Shared03.fact269 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact49 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(DiscreteTopology (sp8)) :=
  propLogic51 _ _ _ Shared03.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact273 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact246 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact259 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact260 : ¬(CompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact268 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic52 _ _ _ Shared03.fact42 Shared03.fact264 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition265 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h594 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h594
private theorem fact266 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h593 : Nonempty (ℕ → ℕ) := condition79
  have _h595 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared03.fact250 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact268 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h600 : Nonempty (ℕ → ℕ) := condition79
  have _h601 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact52 Shared03.fact252 Shared03.fact39 Shared03.fact250 Shared03.fact256 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact270 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic53 _ _ _ Shared03.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : SecondCountableTopology (sp8) :=
  propLogic59 _ _ _ Shared03.fact24 Shared03.fact251 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic43 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h612 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h607 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact271 fact272 h612
  exact h607
private theorem fact274 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact26 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact32 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact21 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact277 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact58 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact6 Shared03.fact249 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic59 _ _ _ Shared03.fact52 Shared03.fact252 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition280 : Nonempty (ℕ → Bool) := by
  have h627 : Nonempty (ℕ → Bool) := inferInstance
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition281 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := by
  have h628 : Nonempty (ℕ → Bool) := condition280
  let : Nonempty (ℕ → Bool) := h628
  have h629 : Nonempty TopologyByExample.MetricFan := condition173
  let : Nonempty TopologyByExample.MetricFan := h629
  have h626 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  exact h626
private theorem fact282 : ¬(PreconnectedSpace (sp1)) :=
  have _h630 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition281
  have _h631 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h634 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition281
  have _h635 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact334 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact286 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic68 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact287 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact286 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact288 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact350 Shared03.fact269 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic68 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic68 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic68 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact343 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(DiscreteTopology (sp1)) :=
  propLogic69 _ _ _ Shared00.fact331 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact296 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact282 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact297 : ¬(CompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact307 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact322 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : SigmaCompactSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact315 Shared03.fact277 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact341 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic72 _ _ _ Shared00.fact333 Shared03.fact264 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h674 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition281
  have _h675 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact348 Shared03.fact250 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact304 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h680 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := condition281
  have _h681 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact345 Shared03.fact252 Shared00.fact348 Shared03.fact250 Shared00.fact323 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact306 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic119 _ _ _ Shared00.fact342 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : SecondCountableTopology (sp1) :=
  propLogic67 _ _ _ Shared00.fact318 Shared03.fact251 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic68 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h692 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h687 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact307 fact308 h692
  exact h687
private theorem fact310 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact330 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact332 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact325 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact351 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact312 Shared03.fact249 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact345 Shared03.fact252 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h707 : Nonempty (ℕ → Bool) := condition280
  let : Nonempty (ℕ → Bool) := h707
  have h708 : Nonempty ℕ := condition122
  let : Nonempty ℕ := h708
  have h706 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h706
private theorem fact317 : ¬(PreconnectedSpace (sp4)) :=
  have _h709 : Nonempty ((ℕ → Bool) × (ℕ)) := condition316
  have _h710 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact318 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h713 : Nonempty ((ℕ → Bool) × (ℕ)) := condition316
  have _h714 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact319 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared00.fact295 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact321 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic68 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact321 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact323 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic68 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic68 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic68 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ Shared00.fact298 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ Shared00.fact286 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact328 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact330 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact317 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared00.fact296 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h743 : Nonempty ((ℕ → Bool) × (ℕ)) := condition316
  have _h744 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact301 Shared03.fact250 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact334 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h749 : Nonempty ((ℕ → Bool) × (ℕ)) := condition316
  have _h750 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic241 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact410 Shared03.fact252 Shared00.fact301 Shared03.fact250 Shared03.fact256 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact336 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic119 _ _ _ Shared00.fact297 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic68 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h759 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h756 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) Shared02.fact409 fact337 h759
  exact h756
private theorem fact339 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact285 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact340 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact290 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact282 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact342 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic67 _ _ _ Shared00.fact303 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact343 : ¬(PreconnectedSpace (sp6)) :=
  have _h769 : Nonempty (ℕ → Bool) := condition280
  have _h770 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h773 : Nonempty (ℕ → Bool) := condition280
  have _h774 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic51 _ _ _ Shared03.fact463 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact346 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact347 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic43 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact349 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact352 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic51 _ _ _ Shared03.fact467 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact353 : ¬(DiscreteTopology (sp6)) :=
  propLogic51 _ _ _ Shared03.fact344 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact354 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact343 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact356 : CompactSpace (sp6) :=
  propLogic59 _ _ _ Shared02.fact314 Shared03.fact246 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact357 : SigmaCompactSpace (sp6) :=
  propLogic59 _ _ _ Shared03.fact474 Shared03.fact277 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h803 : Nonempty (ℕ → Bool) := condition280
  have _h804 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact449 Shared03.fact250 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact360 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h809 : Nonempty (ℕ → Bool) := condition280
  have _h810 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact361 Shared03.fact252 Shared01.fact449 Shared03.fact250 Shared03.fact256 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact362 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic53 _ _ _ Shared00.fact89 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic240 _ _ _ _ _ Shared02.fact314 Shared03.fact246 fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact364 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic43 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact365 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic59 _ _ _ Shared03.fact454 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact366 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic59 _ _ _ Shared03.fact455 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact367 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic59 _ _ _ Shared03.fact446 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact368 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic59 _ _ _ Shared03.fact492 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : ¬(PreconnectedSpace (sp2)) :=
  have _h829 : Nonempty TopologyByExample.MetricFan := condition173
  have _h830 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact370 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h833 : Nonempty TopologyByExample.MetricFan := condition173
  have _h834 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact371 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact164 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact369 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact373 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic68 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact374 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact373 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact375 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact175 Shared03.fact269 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact376 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact379 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact276 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact380 : ¬(DiscreteTopology (sp2)) :=
  propLogic69 _ _ _ Shared03.fact152 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact382 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact383 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact384 : ¬(CompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact385 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : SigmaCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact172 Shared03.fact277 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact387 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact165 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact388 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic169 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact389 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h873 : Nonempty TopologyByExample.MetricFan := condition173
  have _h874 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact167 Shared03.fact250 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact390 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact389 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact391 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic207 _ _ _ _ _ _ _ Shared03.fact154 Shared03.fact251 Shared03.fact140 Shared03.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact392 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact393 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic119 _ _ _ Shared03.fact170 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact394 : SecondCountableTopology (sp2) :=
  propLogic67 _ _ _ Shared03.fact154 Shared03.fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic68 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h889 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h884 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact394 fact395 h889
  exact h884
private theorem fact397 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact151 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact398 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact158 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact399 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact147 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact177 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact401 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact142 Shared03.fact249 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact402 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact171 Shared03.fact252 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact403 : ¬(PreconnectedSpace (sp3)) :=
  have _h903 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition123
  have _h904 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact404 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h907 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition123
  have _h908 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition4
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact405 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact406 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact407 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic68 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact408 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact407 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact409 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact427 Shared03.fact269 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact410 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact411 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact412 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact413 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact276 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact414 : ¬(DiscreteTopology (sp3)) :=
  propLogic68 _ _ _ Shared03.fact260 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact415 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact416 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact417 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact403 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact418 : ¬(CompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact419 : LocallyCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact408 Shared03.fact254 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact420 : SigmaCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact423 Shared03.fact277 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact421 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic68 _ _ _ Shared03.fact268 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact422 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic169 _ _ _ Shared03.fact393 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact423 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h947 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition123
  have _h948 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition265
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact424 Shared03.fact250 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact424 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact425 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic207 _ _ _ _ _ _ _ Shared03.fact397 Shared03.fact251 Shared03.fact418 Shared03.fact383 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact426 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact427 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic74 _ _ _ Shared03.fact274 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact428 : SecondCountableTopology (sp3) :=
  propLogic67 _ _ _ Shared03.fact397 Shared03.fact251 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact429 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic68 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h963 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h958 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact428 fact429 h963
  exact h958
private theorem fact431 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact381 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact432 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact387 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact433 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact377 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact434 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact435 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact435 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact374 Shared03.fact249 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact436 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic67 _ _ _ Shared03.fact420 Shared03.fact252 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact437 : T1Space (sp5) :=
  propLogic67 _ _ _ Shared03.fact398 Shared03.fact275 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact438 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic169 _ _ _ Shared02.fact115 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact439 : ¬(DiscreteTopology (sp5)) :=
  propLogic69 _ _ _ Shared03.fact382 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact440 : ¬(Subsingleton (sp5)) :=
  propLogic7 _ _ fact439 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp5)))
private theorem fact441 : ¬(PreconnectedSpace (sp5)) :=
  propLogic242 _ _ _ _ fact437 fact438 fact440 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp5)))
private theorem fact442 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact426 Shared03.fact269 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact443 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  propLogic112 _ _ _ fact442 fact440 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp5)))
private theorem fact444 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic69 _ _ _ Shared03.fact411 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact445 : CompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact371 Shared03.fact246 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact446 : NormalSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact121 Shared03.fact266 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h1003 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h1002 : CompletelyNormalSpace ℕ := propLogic3 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) Shared00.fact141 h1003
    exact h1002
private theorem fact448 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic62 _ _ fact447 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact449 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic48 _ _ fact448 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact450 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic258 _ _ _ _ _ Shared03.fact371 Shared02.fact130 Shared02.fact103 fact449 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact451 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact450 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact452 : ¬(TopologyByExample.StronglyConnectedSpace (sp5)) :=
  propLogic119 _ _ _ fact451 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact453 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic159 _ _ _ _ fact445 fact446 fact452 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp5)))
private theorem fact454 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic68 _ _ _ Shared03.fact262 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact455 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact456 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic68 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact457 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic68 _ _ _ Shared03.fact278 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic68 _ _ _ Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact459 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic68 _ _ _ Shared03.fact276 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact460 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact461 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact109 («conditional_rule.sum-finitely-generated-homology» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact462 : ¬(TopologyByExample.AcyclicSpace (sp5)) :=
  propLogic6 _ _ fact461 (fun _ ↦ «conditional_rule.acyclic-implies-finitely-generated-homology» (X := (sp5)))
private theorem fact463 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact462 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (sp5)))
private theorem fact464 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact441 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact465 : LocallyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact407 Shared03.fact254 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact466 : SigmaCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact421 Shared03.fact277 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact467 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic69 _ _ _ Shared02.fact114 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact468 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic243 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact115 Shared03.fact260 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact469 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact468 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact470 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic207 _ _ _ _ _ _ _ Shared03.fact396 Shared03.fact251 Shared03.fact409 Shared03.fact382 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact471 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact469 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact472 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic119 _ _ _ Shared02.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact473 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic128 _ _ _ _ _ Shared03.fact371 Shared03.fact246 fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact474 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic68 _ _ _ Shared03.fact261 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact475 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact380 Shared03.fact257 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact476 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact386 Shared03.fact258 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact477 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact376 Shared03.fact259 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact478 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact434 Shared03.fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact479 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact373 Shared03.fact249 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact480 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact419 Shared03.fact252 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact481 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h1065 : Nonempty ℝ := condition42
  have _h1066 : Nonempty ℝ := condition42
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact482 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h1069 : Nonempty ℝ := condition42
  have _h1070 : Nonempty ℝ := condition42
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact483 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact481 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact484 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic20 _ _ _ Shared03.fact322 Shared03.fact326 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact485 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic100 _ _ Shared02.fact181 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact486 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic100 _ _ Shared03.fact304 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact487 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic6 _ _ fact482 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact488 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic7 _ _ fact481 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact489 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic110 _ _ Shared03.fact459 Shared03.fact459 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact490 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic110 _ _ Shared03.fact472 Shared03.fact472 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact491 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact492 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact493 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact494 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic103 _ _ Shared02.fact178 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact0, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact26, fact27, fact30, fact31, fact32, fact34, fact35, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact0) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact40, fact41⟩, realises10⟩
-- 0010000000000000000000100000000: sum(plane, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) := ⟨fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact49, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact72, fact71, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  Core.mk_realises 4194308 (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact49) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact72) (dec_false fact71) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact77, fact78⟩, realises36⟩
-- 0000000000000000000100000000001: sum(baire-space, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact81, fact82, fact83, fact84, fact86, fact88, fact90, fact92, fact94, fact95, fact96, fact98, fact85, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact115, fact114, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  Core.mk_realises 1074266112 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact98) (dec_false fact85) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact115) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact120, fact121⟩, realises53⟩
-- 0000000000000000110100000000001: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact124, fact125, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact136, fact138, fact139, fact129, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact152, fact155, fact154, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  Core.mk_realises 1074462720 (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_false fact129) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_true fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact152) (dec_false fact155) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact160, fact161⟩, realises55⟩
-- 0000000000000001110100000000001: pol-compactum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(PreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(LocallyConnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallySeparatedSpace TopologyByExample.PolCompactum)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum)) ∧ (¬(DiscreteTopology TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum)) ∧ (¬(ContractibleSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum)) ∧ (CompactSpace TopologyByExample.PolCompactum) ∧ (LocallyCompactSpace TopologyByExample.PolCompactum) ∧ (SigmaCompactSpace TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum)) ∧ (¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum) := ⟨fact163, fact164, fact126, fact165, fact166, fact87, fact89, fact91, fact93, fact135, fact137, fact97, Shared00.fact274, fact167, fact168, Shared00.fact260, Shared00.fact276, Shared00.fact271, fact104, Shared00.fact275, fact169, fact170, Shared00.fact264, fact171, fact151, fact172, fact113, Shared00.fact270, Shared00.fact269, Shared00.fact265, Shared00.fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.PolCompactum) = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  Core.mk_realises 1074495488 (dec_false fact163) (dec_false fact164) (dec_false fact126) (dec_false fact165) (dec_false fact166) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact135) (dec_false fact137) (dec_false fact97) (dec_false Shared00.fact274) (dec_false fact167) (dec_false fact168) (dec_true Shared00.fact260) (dec_true Shared00.fact276) (dec_true Shared00.fact271) (dec_false fact104) (dec_true Shared00.fact275) (dec_false fact169) (dec_false fact170) (dec_false Shared00.fact264) (dec_false fact171) (dec_false fact151) (dec_false fact172) (dec_false fact113) (dec_false Shared00.fact270) (dec_false Shared00.fact269) (dec_false Shared00.fact265) (dec_true Shared00.fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolCompactum), inferInstance, ⟨Shared00.fact263, Shared00.fact266⟩, realises56⟩
-- 0000000000000000010100000000111: sum(plane, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact174, fact175, fact176, fact177, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact178, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact201, fact200, fact202, fact203, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  Core.mk_realises 1879703552 (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact178) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact201) (dec_false fact200) (dec_false fact202) (dec_true fact203) (dec_true fact204) (dec_true fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact206, fact207⟩, realises80⟩
-- 0000000000000000110100100000111: sum(sum(plane, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact210, fact211, fact212, fact213, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact214, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact238, fact237, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  Core.mk_realises 1883963392 (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact214) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact238) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact243, fact244⟩, realises90⟩
-- 0000010000000000000000000001111: sum(baire-space, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact245, fact246, fact247, fact248, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact249, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact266, fact267, fact268, fact269, fact270, fact273, fact272, fact274, fact275, fact276, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  Core.mk_realises 2013265952 (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact249) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact273) (dec_false fact272) (dec_true fact274) (dec_true fact275) (dec_true fact276) (dec_true fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact278, fact279⟩, realises103⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact282, fact283, fact284, fact285, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact286, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact309, fact308, fact310, fact311, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact286) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact309) (dec_false fact308) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact314, fact315⟩, realises107⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact317, fact318, fact319, fact320, fact322, Shared02.fact421, fact323, fact324, fact325, fact326, fact327, fact328, fact321, fact329, fact330, Shared02.fact395, Shared02.fact406, Shared02.fact415, fact331, Shared02.fact404, fact332, fact333, fact334, fact335, fact336, fact338, fact337, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_true Shared02.fact421) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact321) (dec_false fact329) (dec_false fact330) (dec_false Shared02.fact395) (dec_true Shared02.fact406) (dec_true Shared02.fact415) (dec_false fact331) (dec_false Shared02.fact404) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact338) (dec_false fact337) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared02.fact398, Shared02.fact411⟩, realises112⟩
-- 0000010000000001110000000001111: sum(cantor-set, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact343, fact344, fact345, fact346, fact348, Shared03.fact367, fact349, fact350, fact351, fact352, fact353, Shared03.fact357, fact347, fact354, fact355, fact356, Shared03.fact352, fact357, Shared03.fact356, Shared03.fact346, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  Core.mk_realises 2013495328 (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact348) (dec_true Shared03.fact367) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false Shared03.fact357) (dec_false fact347) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true Shared03.fact352) (dec_true fact357) (dec_false Shared03.fact356) (dec_false Shared03.fact346) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared03.fact338, Shared03.fact362⟩, realises116⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact369, fact370, fact371, fact372, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact373, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact396, fact395, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact373) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact396) (dec_false fact395) (dec_true fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact401, fact402⟩, realises132⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact403, fact404, fact405, fact406, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact407, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact430, fact429, fact431, fact432, fact433, fact434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact407) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_true fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact430) (dec_false fact429) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_true fact434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact435, fact436⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact441, fact443, fact444, fact453, fact455, fact442, fact456, fact457, fact458, fact459, fact439, fact460, fact454, fact463, fact464, fact445, fact465, fact466, fact467, fact438, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact453) (dec_false fact455) (dec_true fact442) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact439) (dec_false fact460) (dec_false fact454) (dec_false fact463) (dec_false fact464) (dec_true fact445) (dec_true fact465) (dec_true fact466) (dec_false fact467) (dec_true fact438) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_true fact476) (dec_true fact477) (dec_true fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact479, fact480⟩, realises139⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact481, fact482, Shared03.fact311, fact483, fact484, Shared03.fact326, Shared03.fact324, Shared03.fact328, Shared03.fact334, fact485, fact486, Shared03.fact315, Shared03.fact295, fact487, fact488, Shared03.fact282, fact489, fact490, Shared03.fact313, Shared03.fact306, fact493, fact492, Shared03.fact285, fact491, fact494, Shared03.fact308, Shared03.fact291, Shared03.fact290, Shared03.fact293, Shared03.fact288, Shared03.fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact481) (dec_false fact482) (dec_true Shared03.fact311) (dec_false fact483) (dec_false fact484) (dec_false Shared03.fact326) (dec_false Shared03.fact324) (dec_false Shared03.fact328) (dec_false Shared03.fact334) (dec_false fact485) (dec_false fact486) (dec_false Shared03.fact315) (dec_true Shared03.fact295) (dec_false fact487) (dec_false fact488) (dec_false Shared03.fact282) (dec_true fact489) (dec_true fact490) (dec_false Shared03.fact313) (dec_false Shared03.fact306) (dec_true fact493) (dec_true fact492) (dec_true Shared03.fact285) (dec_true fact491) (dec_false fact494) (dec_true Shared03.fact308) (dec_true Shared03.fact291) (dec_true Shared03.fact290) (dec_true Shared03.fact293) (dec_true Shared03.fact288) (dec_true Shared03.fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨Shared03.fact284, Shared03.fact318⟩, realises182⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
