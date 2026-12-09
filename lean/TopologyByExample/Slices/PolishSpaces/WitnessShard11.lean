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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.PolishSpacesClassic3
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
private noncomputable abbrev sp8 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp9 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp10 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3
  have h4 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h4
  have _h2 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h5 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h9 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h9
  have h10 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h10
  have _h8 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h11 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact258 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact6 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact264 Shared02.fact326 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact261 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(DiscreteTopology (sp1)) :=
  propLogic97 _ _ _ Shared02.fact255 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact321 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact15 : ¬(CompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact241 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact16 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact248 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact16 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact18 : SigmaCompactSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact245 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact19 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact259 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic98 _ _ _ Shared02.fact257 Shared02.fact311 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h53 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h53
  have h54 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h54
  have _h52 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h55 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic185 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact263 Shared01.fact180 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact21 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h61 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h61
  have h62 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h62
  have _h60 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h63 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic186 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact262 Shared02.fact324 Shared02.fact263 Shared01.fact180 Shared02.fact250 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact25 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic126 _ _ _ Shared02.fact260 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : SecondCountableTopology (sp1) :=
  propLogic96 _ _ _ Shared02.fact246 Shared02.fact323 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h74 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h69 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact26 fact27 h74
  exact h69
private theorem fact29 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact254 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact256 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact251 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact265 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact239 Shared02.fact306 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact262 Shared02.fact324 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(PreconnectedSpace (sp3)) :=
  have _h88 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h89 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h92 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h93 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic97 _ _ _ Shared02.fact226 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact39 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic99 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact41 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact237 Shared02.fact326 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic99 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic99 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ Shared01.fact205 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : ¬(DiscreteTopology (sp3)) :=
  propLogic97 _ _ _ Shared02.fact221 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact321 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact48 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact36 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact49 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact50 : ¬(CompactSpace (sp3)) :=
  propLogic97 _ _ _ Shared02.fact211 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact51 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic97 _ _ _ Shared02.fact210 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact53 : SigmaCompactSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact232 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic97 _ _ _ Shared02.fact227 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact55 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic153 _ _ _ Shared02.fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact56 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h134 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h135 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic185 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact236 Shared01.fact180 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact57 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact56 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic172 _ _ _ _ _ _ _ Shared02.fact230 Shared02.fact323 Shared02.fact212 Shared02.fact221 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic126 _ _ _ Shared02.fact229 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact61 : SecondCountableTopology (sp3) :=
  propLogic96 _ _ _ Shared02.fact230 Shared02.fact323 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic99 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h150 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h145 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact61 fact62 h150
  exact h145
private theorem fact64 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact220 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact65 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact222 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact66 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact218 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact238 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact214 Shared02.fact306 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact231 Shared02.fact324 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact70 : ¬(PreconnectedSpace (sp6)) :=
  have h165 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h165
  have h167 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h167
  have h166 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h167
    exact (inferInstance))
  let : Nonempty ℕ := h166
  have _h164 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h168 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h172 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h172
  have h174 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h174
  have h173 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h174
    exact (inferInstance))
  let : Nonempty ℕ := h173
  have _h171 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h175 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact72 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact272 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact73 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact70 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic99 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact75 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact76 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact301 Shared02.fact326 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact77 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact78 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic99 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic99 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact285 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact81 : ¬(DiscreteTopology (sp6)) :=
  propLogic97 _ _ _ Shared00.fact269 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact321 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact83 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact84 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact85 : ¬(CompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact252 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact86 : RegularSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact282 Shared02.fact313 («conditional_rule.sum-regular» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact87 : WeaklyLocallyCompactSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact304 Shared02.fact305 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact88 : LocallyCompactSpace (sp6) :=
  propLogic1 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp6)))
private theorem fact89 : SigmaCompactSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact291 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact90 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact279 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact91 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic98 _ _ _ Shared00.fact271 Shared02.fact311 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h219 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h219
  have h221 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h221
  have h220 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h221
    exact (inferInstance))
  let : Nonempty ℕ := h220
  have _h218 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h222 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic185 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact295 Shared01.fact180 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact92 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact94 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h228 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h228
  have h230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h230
  have h229 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h230
    exact (inferInstance))
  let : Nonempty ℕ := h229
  have _h227 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h231 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 Shared02.fact324 Shared00.fact295 Shared01.fact180 Shared01.fact185 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact95 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact93 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact96 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic126 _ _ _ Shared00.fact284 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact97 : SecondCountableTopology (sp6) :=
  propLogic96 _ _ _ Shared00.fact288 Shared02.fact323 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact98 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic99 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h242 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h237 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact97 fact98 h242
  exact h237
private theorem fact100 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact268 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact101 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact270 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact102 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact262 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact103 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact302 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact254 Shared02.fact306 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact105 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic96 _ _ _ Shared00.fact289 Shared02.fact324 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact106 : ¬(PreconnectedSpace (sp4)) :=
  have h258 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h258
  have h257 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h258
    exact (inferInstance))
  let : Nonempty ℕ := h257
  have _h256 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h259 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact107 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h264 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h264
  have h263 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h264
    exact (inferInstance))
  let : Nonempty ℕ := h263
  have _h262 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h265 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact108 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic99 _ _ _ Shared02.fact309 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact109 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact110 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic99 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact111 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact112 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact420 Shared02.fact326 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact113 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic99 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic99 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic99 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic99 _ _ _ Shared01.fact205 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact117 : ¬(DiscreteTopology (sp4)) :=
  propLogic99 _ _ _ Shared02.fact310 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact118 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic99 _ _ _ Shared02.fact321 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact119 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact107 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact120 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact121 : ¬(CompactSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact350 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact122 : RegularSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact404 Shared02.fact313 («conditional_rule.sum-regular» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact123 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact426 Shared02.fact305 («conditional_rule.sum-weakly-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact124 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact125 : SigmaCompactSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact416 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact126 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic99 _ _ _ Shared01.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact127 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic153 _ _ _ Shared03.fact387 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact128 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h310 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h310
  have h309 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h310
    exact (inferInstance))
  let : Nonempty ℕ := h309
  have _h308 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h311 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic185 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact417 Shared01.fact180 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact129 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact128 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact130 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic172 _ _ _ _ _ _ _ Shared03.fact411 Shared02.fact323 Shared03.fact405 Shared03.fact378 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact129 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact132 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic112 _ _ _ Shared01.fact202 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact133 : SecondCountableTopology (sp4) :=
  propLogic96 _ _ _ Shared03.fact411 Shared02.fact323 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact134 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic99 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h326 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h321 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact133 fact134 h326
  exact h321
private theorem fact136 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact376 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact137 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact381 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact138 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact373 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact139 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact425 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact369 Shared02.fact306 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact141 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic96 _ _ _ Shared03.fact413 Shared02.fact324 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact142 : T1Space (sp7) :=
  propLogic96 _ _ _ Shared03.fact389 Shared01.fact204 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact143 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic153 _ _ _ Shared01.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact144 : ¬(DiscreteTopology (sp7)) :=
  propLogic97 _ _ _ Shared03.fact377 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact145 : ¬(Subsingleton (sp7)) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact146 : ¬(PreconnectedSpace (sp7)) :=
  propLogic197 _ _ _ _ fact142 fact143 fact145 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp7)))
private theorem fact147 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact418 Shared02.fact326 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact148 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic182 _ _ _ fact147 fact145 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp7)))
private theorem fact149 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact391 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact150 : CompactSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact351 Shared02.fact304 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact151 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ _ Shared02.fact304 Shared02.fact318 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact152 : NormalSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact67 fact151 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact153 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic71 _ _ _ _ Shared03.fact353 Shared03.fact354 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact154 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ _ fact153 Shared01.fact75 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
private theorem fact155 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ _ fact154 Shared01.fact74 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact156 : ¬(TopologyByExample.StronglyConnectedSpace (sp7)) :=
  propLogic126 _ _ _ fact155 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact157 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic180 _ _ _ _ fact150 fact152 fact156 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp7)))
private theorem fact158 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic99 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact159 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact160 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic99 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic99 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic99 _ _ _ Shared01.fact205 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact164 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact321 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact165 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact148 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact166 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact167 : RegularSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact402 Shared02.fact313 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact168 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact366 Shared02.fact305 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact169 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact170 : SigmaCompactSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact414 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact171 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact172 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact63 Shared02.fact310 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact172 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact174 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic172 _ _ _ _ _ _ _ Shared03.fact409 Shared02.fact323 Shared03.fact359 Shared03.fact377 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact175 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact173 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact176 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic126 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact177 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact351 Shared02.fact304 Shared01.fact195 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact178 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic99 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact179 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact375 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact180 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact380 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact181 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact372 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact182 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact424 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact367 Shared02.fact306 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact184 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact412 Shared02.fact324 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact185 : ¬(PreconnectedSpace (sp9)) :=
  have _h426 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h427 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h430 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h431 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : LocallyConnectedSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact175 Shared03.fact178 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic14 _ _ fact185 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact189 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic36 _ _ _ Shared02.fact170 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact191 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact195 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact225 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact231 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact200 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : ¬(DiscreteTopology (sp9)) :=
  propLogic36 _ _ _ Shared03.fact163 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact196 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : ¬(ContractibleSpace (sp9)) :=
  propLogic14 _ _ fact186 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact199 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact200 : ¬(CompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : ¬(WeaklyLocallyCompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact137 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact202 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic14 _ _ fact201 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp9)))
private theorem fact203 : SigmaCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact183 Shared03.fact203 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact185 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic49 _ _ _ Shared03.fact170 Shared02.fact285 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact206 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h472 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h473 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic226 _ _ _ _ _ Shared02.fact175 Shared02.fact289 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic14 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact208 : SecondCountableTopology (sp9) :=
  propLogic55 _ _ _ Shared03.fact149 Shared03.fact206 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact209 : T2Space (sp9) :=
  propLogic55 _ _ _ Shared03.fact181 Shared03.fact215 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact210 : BaireSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact182 Shared02.fact267 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic95 _ _ _ _ _ _ fact203 fact208 fact209 fact210 fact202 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp9)))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic14 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact198 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic36 _ _ _ Shared02.fact169 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h492 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h489 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact208 fact214 h492
  exact h489
private theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact159 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact217 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact158 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact218 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact154 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact219 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact153 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact133 Shared03.fact134 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact209 Shared03.fact205 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact222 : ¬(PreconnectedSpace (sp10)) :=
  have h507 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h507
  have _h506 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h507
    exact (inferInstance))
  have _h508 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic36 _ _ _ Shared02.fact11 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact223 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h512 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h512
  have _h511 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h512
    exact (inferInstance))
  have _h513 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic36 _ _ _ Shared02.fact13 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact224 : LocallyConnectedSpace (sp10) :=
  propLogic26 _ _ _ Shared01.fact28 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact225 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic138 _ _ _ Shared02.fact10 Shared02.fact284 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact226 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact225 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact227 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have h523 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h523
  have _h522 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h523
    exact (inferInstance))
  have _h524 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ Shared02.fact293 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact228 : ¬(TotallyDisconnectedSpace (sp10)) :=
  have h528 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h528
  have _h527 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h528
    exact (inferInstance))
  have _h529 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ Shared02.fact299 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact229 : ¬(TotallySeparatedSpace (sp10)) :=
  have h533 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h533
  have _h532 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h533
    exact (inferInstance))
  have _h534 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ Shared02.fact300 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h538 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h538
  have _h537 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h538
    exact (inferInstance))
  have _h539 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ Shared02.fact302 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  have h543 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h543
  have _h542 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h543
    exact (inferInstance))
  have _h544 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ Shared02.fact296 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact232 : ¬(DiscreteTopology (sp10)) :=
  have h548 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h548
  have _h547 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h548
    exact (inferInstance))
  propLogic32 _ _ Shared02.fact277 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact233 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  have h552 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h552
  have _h551 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h552
    exact (inferInstance))
  have _h553 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic33 _ _ _ Shared02.fact294 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact234 : SigmaCompactSpace (sp10) :=
  propLogic26 _ _ _ Shared03.fact415 Shared03.fact203 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact235 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ Shared03.fact202 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact236 : RegularSpace (sp10) :=
  propLogic26 _ _ _ Shared03.fact403 fact235 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact237 : T1Space (sp10) :=
  propLogic26 _ _ _ Shared03.fact388 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact238 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  have h566 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h566
  have _h565 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h566
    exact (inferInstance))
  have _h567 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic33 _ _ _ Shared02.fact276 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact239 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic105 _ _ _ _ _ fact234 fact236 fact237 fact238 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp10)))
private theorem fact240 : ¬(ContractibleSpace (sp10)) :=
  propLogic36 _ _ _ Shared01.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact241 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic51 _ _ _ Shared02.fact35 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact242 : ¬(CompactSpace (sp10)) :=
  have h576 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h576
  have _h575 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h576
    exact (inferInstance))
  have _h577 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic36 _ _ _ Shared03.fact349 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact243 : ¬(WeaklyLocallyCompactSpace (sp10)) :=
  have h582 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h582
  have _h581 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h582
    exact (inferInstance))
  have _h583 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ Shared03.fact137 («conditional_rule.product-weakly-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact244 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic14 _ _ fact243 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp10)))
private theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic49 _ _ _ Shared03.fact393 Shared03.fact186 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact246 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic41 _ _ _ Shared02.fact285 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h592 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h592
  have _h591 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h592
    exact (inferInstance))
  have _h593 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact399 Shared03.fact144 fact247 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact249 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic14 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact250 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have h599 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h599
  have _h598 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h599
    exact (inferInstance))
  have _h600 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic29 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact399 Shared03.fact362 Shared03.fact144 Shared03.fact206 fact247 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic14 _ _ fact249 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact252 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have h606 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h606
  have _h605 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h606
    exact (inferInstance))
  have _h607 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic51 _ _ _ Shared01.fact37 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact253 : SecondCountableTopology (sp10) :=
  propLogic26 _ _ _ Shared03.fact410 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  have h614 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h614
  have _h613 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h614
    exact (inferInstance))
  have _h615 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic33 _ _ _ Shared02.fact278 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h617 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h609 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact253 fact254 h617
  exact h609
private theorem fact256 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic164 _ _ _ _ _ _ _ _ Shared03.fact347 Shared02.fact279 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact257 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic26 _ _ _ Shared03.fact371 Shared02.fact275 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact258 : CompletelyNormalSpace (sp10) :=
  have h625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h625
  have _h624 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h625
    exact (inferInstance))
  propLogic42 _ _ _ Shared03.fact347 Shared02.fact272 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact259 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic12 _ _ _ _ fact253 fact258 fact257 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp10)))
private theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic26 _ _ _ Shared03.fact368 Shared03.fact134 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact261 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic26 _ _ _ Shared03.fact362 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact262 : ¬(PreconnectedSpace (sp5)) :=
  have h634 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h634
  have _h633 : Nonempty (sp9) := inferInstance
  have h636 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h636
  have _h635 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h636
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h640 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h640
  have _h639 : Nonempty (sp9) := inferInstance
  have h642 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h642
  have _h641 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h642
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact264 : LocallyConnectedSpace (sp5) :=
  propLogic96 _ _ _ fact187 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact262 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact266 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic97 _ _ _ fact189 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp9)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact268 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact191 («conditional_rule.sum-totally-path-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact269 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact192 («conditional_rule.sum-totally-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact270 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic97 _ _ _ fact193 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (Bool)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact194 («conditional_rule.sum-zero-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic97 _ _ _ fact195 («conditional_rule.sum-scattered» (X := (sp9)) (Y := (Bool)))
private theorem fact273 : ¬(DiscreteTopology (sp5)) :=
  propLogic97 _ _ _ fact196 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic97 _ _ _ fact197 («conditional_rule.sum-punctiform» (X := (sp9)) (Y := (Bool)))
private theorem fact275 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact263 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact276 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact262 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact277 : ¬(CompactSpace (sp5)) :=
  propLogic97 _ _ _ fact200 («conditional_rule.sum-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact278 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact201 («conditional_rule.sum-weakly-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact279 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic14 _ _ fact278 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp5)))
private theorem fact280 : SigmaCompactSpace (sp5) :=
  propLogic96 _ _ _ fact203 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact282 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact283 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h684 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h684
  have _h683 : Nonempty (sp9) := inferInstance
  have h686 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h686
  have _h685 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h686
    exact (inferInstance))
  propLogic142 _ _ _ _ _ fact192 Shared02.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (Bool)))
private theorem fact284 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact285 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ fact221 Shared02.fact110 fact205 Shared02.fact55 fact211 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp9)) (Y := (Bool)))
private theorem fact286 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact284 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact287 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact288 : SecondCountableTopology (sp5) :=
  propLogic96 _ _ _ fact208 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (sp9)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic97 _ _ _ fact214 («conditional_rule.sum-embeddable-in-real-line» (X := (sp9)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h701 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h696 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact288 fact289 h701
  exact h696
private theorem fact291 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic97 _ _ _ fact216 («conditional_rule.sum-dim-at-most-one» (X := (sp9)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact217 («conditional_rule.sum-finite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact293 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact218 («conditional_rule.sum-countable-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact219 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact295 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic96 _ _ _ fact220 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (sp9)) (Y := (Bool)))
private theorem fact296 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic96 _ _ _ fact221 Shared02.fact110 («conditional_rule.sum-separable» (X := (sp9)) (Y := (Bool)))
private theorem fact297 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact145 Shared01.fact180 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic182 _ _ _ Shared02.fact326 Shared01.fact201 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h720 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h720
  have h721 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h721
  have _h719 : Nonempty (sp8) := inferInstance
  have _h722 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic99 _ _ _ fact298 («conditional_rule.product-path-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(LocallyConnectedSpace (sp0)) :=
  have h726 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h726
  have h727 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h727
  have _h725 : Nonempty (sp8) := inferInstance
  have _h728 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic99 _ _ _ Shared02.fact309 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic125 _ _ _ Shared03.fact212 Shared01.fact201 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact303 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h736 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h736
  have h737 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h737
  have _h735 : Nonempty (sp8) := inferInstance
  have _h738 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact223 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h742 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h742
  have h743 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h743
  have _h741 : Nonempty (sp8) := inferInstance
  have _h744 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact222 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : ¬(TotallySeparatedSpace (sp0)) :=
  have h748 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h748
  have h749 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h749
  have _h747 : Nonempty (sp8) := inferInstance
  have _h750 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact226 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h754 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h754
  have h755 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h755
  have _h753 : Nonempty (sp8) := inferInstance
  have _h756 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact232 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h760 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h760
  have h761 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h761
  have _h759 : Nonempty (sp8) := inferInstance
  have _h762 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact201 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : ¬(DiscreteTopology (sp0)) :=
  have _h765 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic32 _ _ Shared03.fact164 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h769 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h769
  have h770 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h770
  have _h768 : Nonempty (sp8) := inferInstance
  have _h771 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ Shared03.fact197 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h775 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h775
  have h776 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h776
  have _h774 : Nonempty (sp8) := inferInstance
  have _h777 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact136 Shared03.fact217 Shared03.fact171 Shared02.fact320 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic14 _ _ fact298 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(ContractibleSpace (sp0)) :=
  propLogic99 _ _ _ fact311 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact313 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic126 _ _ _ Shared03.fact167 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact314 : ¬(CompactSpace (sp0)) :=
  have h787 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h787
  have h788 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h788
  have _h786 : Nonempty (sp8) := inferInstance
  have _h789 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact139 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h794 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h794
  have h795 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h795
  have _h793 : Nonempty (sp8) := inferInstance
  have _h796 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic97 _ _ _ Shared03.fact228 («conditional_rule.product-weakly-locally-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact315 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact317 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact211 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact187 Shared01.fact198 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact319 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic97 _ _ _ Shared03.fact171 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact320 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared03.fact218 Shared02.fact318 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic128 _ _ _ _ fact320 fact316 fact318 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact322 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact321 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact323 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared03.fact207 Shared02.fact323 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact135 Shared02.fact306 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : BaireSpace (sp0) :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact326 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic95 _ _ _ _ _ _ fact317 fact323 fact320 fact325 fact316 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact327 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact322 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h823 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h823
  have h824 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h824
  have _h822 : Nonempty (sp8) := inferInstance
  have _h825 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ Shared03.fact199 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h829 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h829
  have h830 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h830
  have _h828 : Nonempty (sp8) := inferInstance
  have _h831 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic211 _ _ _ _ _ Shared02.fact304 Shared01.fact195 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h835 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h836 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic138 _ _ _ Shared03.fact195 Shared02.fact293 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact331 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h839 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h839
  have h840 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h840
  have _h838 : Nonempty (sp8) := inferInstance
  have _h841 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ fact330 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact332 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h845 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h845
  have h846 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h846
  have _h844 : Nonempty (sp8) := inferInstance
  have _h847 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ Shared03.fact160 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact333 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h851 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h851
  have h852 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h852
  have _h850 : Nonempty (sp8) := inferInstance
  have _h853 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ Shared03.fact165 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact334 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h857 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h857
  have h858 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h858
  have _h856 : Nonempty (sp8) := inferInstance
  have _h859 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ Shared03.fact155 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h863 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h863
  have h864 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h864
  have _h862 : Nonempty (sp8) := inferInstance
  have _h865 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic126 _ _ _ Shared03.fact227 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact210 Shared02.fact324 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact145 Shared03.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact338 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact191 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact339 : ¬(LocallyConnectedSpace (sp2)) :=
  have h875 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h875
  have h876 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h876
  have _h874 : Nonempty (sp8) := inferInstance
  have _h877 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact24 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact340 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic125 _ _ _ Shared03.fact212 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact341 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact342 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have h885 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h885
  have h886 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h886
  have _h884 : Nonempty (sp8) := inferInstance
  have _h887 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact343 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have h891 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h891
  have h892 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h892
  have _h890 : Nonempty (sp8) := inferInstance
  have _h893 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact344 : ¬(TotallySeparatedSpace (sp2)) :=
  have h897 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h897
  have h898 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h898
  have _h896 : Nonempty (sp8) := inferInstance
  have _h899 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h903 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h903
  have h904 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h904
  have _h902 : Nonempty (sp8) := inferInstance
  have _h905 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact43 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact346 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have h909 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h909
  have h910 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h910
  have _h908 : Nonempty (sp8) := inferInstance
  have _h911 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact38 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact347 : ¬(DiscreteTopology (sp2)) :=
  have _h914 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic32 _ _ Shared03.fact164 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact348 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have h918 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h918
  have h919 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h919
  have _h917 : Nonempty (sp8) := inferInstance
  have _h920 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact349 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have h924 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h924
  have h925 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h925
  have _h923 : Nonempty (sp8) := inferInstance
  have _h926 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact136 Shared03.fact217 Shared03.fact171 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact350 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact351 : ContractibleSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact184 fact350 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact352 : ContractibleSpace (sp2) :=
  propLogic96 _ _ _ fact351 Shared03.fact12 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact353 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic126 _ _ _ Shared03.fact167 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact354 : ¬(CompactSpace (sp2)) :=
  have h936 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h936
  have h937 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h937
  have _h935 : Nonempty (sp8) := inferInstance
  have _h938 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ Shared03.fact139 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact355 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have h943 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h943
  have h944 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h944
  have _h942 : Nonempty (sp8) := inferInstance
  have _h945 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ Shared03.fact228 («conditional_rule.product-weakly-locally-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact356 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact355 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact357 : SigmaCompactSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact211 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact358 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact187 Shared03.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact359 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic99 _ _ _ Shared03.fact28 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact360 : T2Space (sp2) :=
  propLogic1 _ _ _ Shared03.fact218 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic128 _ _ _ _ fact360 fact356 fact358 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h3 := h3))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact363 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ Shared03.fact207 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact364 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact135 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact365 : BaireSpace (sp2) :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact366 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic95 _ _ _ _ _ _ fact357 fact363 fact360 fact365 fact356 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact367 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have h972 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h972
  have h973 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h973
  have _h971 : Nonempty (sp8) := inferInstance
  have _h974 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared03.fact37 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact369 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have h978 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h978
  have h979 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h979
  have _h977 : Nonempty (sp8) := inferInstance
  have _h980 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic211 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact370 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have h984 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h984
  have h985 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h985
  have _h983 : Nonempty (sp8) := inferInstance
  have _h986 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic125 _ _ _ Shared03.fact223 Shared03.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact371 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have h990 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h990
  have h991 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h991
  have _h989 : Nonempty (sp8) := inferInstance
  have _h992 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ Shared03.fact160 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact372 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have h996 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h996
  have h997 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h997
  have _h995 : Nonempty (sp8) := inferInstance
  have _h998 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ Shared03.fact165 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact373 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have h1002 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1002
  have h1003 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1003
  have _h1001 : Nonempty (sp8) := inferInstance
  have _h1004 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ Shared03.fact155 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact374 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have h1008 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1008
  have h1009 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1009
  have _h1007 : Nonempty (sp8) := inferInstance
  have _h1010 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ Shared03.fact227 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact375 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ Shared03.fact210 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact376 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic138 _ _ _ Shared02.fact196 Shared02.fact284 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact377 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact376 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact378 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h1019 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1020 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic35 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact182 Shared03.fact214 Shared03.fact170 Shared02.fact299 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact379 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact228 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp8)))
private theorem fact380 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic128 _ _ _ _ Shared03.fact218 fact379 Shared03.fact187 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h3 := h3))
private theorem fact381 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic14 _ _ fact380 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact382 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic95 _ _ _ _ _ _ Shared03.fact211 Shared03.fact207 Shared03.fact218 Shared03.fact136 fact379 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact383 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic14 _ _ fact381 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact384 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h1033 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1034 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic140 _ _ _ _ _ Shared02.fact147 Shared02.fact173 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact385 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ Shared03.fact176 Shared02.fact277 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact386 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared02.fact281 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact387 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact247 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact388 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
private theorem fact389 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact387 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h1045 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * - 
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h1044 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic227 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact144 Shared03.fact205 Shared02.fact278 h1045
  exact h1044
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact0, fact1, fact2, fact3, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact4, fact13, fact14, fact15, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact28, fact27, fact29, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact4) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact27) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact33, fact34⟩, realises72⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact35, fact36, fact37, fact38, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact39, fact48, fact49, fact50, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact63, fact62, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact39) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact63) (dec_false fact62) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact68, fact69⟩, realises73⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact70, fact71, fact72, fact73, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact74, fact83, fact84, fact85, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact99, fact98, fact100, fact101, fact102, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact74) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact99) (dec_false fact98) (dec_true fact100) (dec_true fact101) (dec_true fact102) (dec_true fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact104, fact105⟩, realises74⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact106, fact107, fact108, fact109, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact110, fact119, fact120, fact121, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact135, fact134, fact136, fact137, fact138, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact110) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135) (dec_false fact134) (dec_true fact136) (dec_true fact137) (dec_true fact138) (dec_true fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact140, fact141⟩, realises75⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact146, fact148, fact149, fact157, fact159, fact147, fact160, fact161, fact162, fact163, fact144, fact164, fact158, fact165, fact166, fact150, fact169, fact170, fact171, fact143, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact157) (dec_false fact159) (dec_true fact147) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact144) (dec_false fact164) (dec_false fact158) (dec_false fact165) (dec_false fact166) (dec_true fact150) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_true fact143) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact183, fact184⟩, realises77⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact189, fact198, fact199, fact200, fact202, fact203, fact204, fact205, fact206, fact207, fact211, fact212, fact213, fact215, fact214, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact189) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact220, fact221⟩, realises109⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact239, fact240, fact241, fact242, fact244, fact234, fact245, fact246, fact248, fact249, fact250, fact251, fact252, fact255, fact254, fact238, fact256, fact257, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_true fact234) (dec_false fact245) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact255) (dec_false fact254) (dec_false fact238) (dec_true fact256) (dec_true fact257) (dec_true fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact260, fact261⟩, realises111⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact262, fact263, fact264, fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact266, fact275, fact276, fact277, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact290, fact289, fact291, fact292, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact266) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact290) (dec_false fact289) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact295, fact296⟩, realises112⟩
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact297, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact312, fact313, fact314, fact316, fact317, fact318, fact319, fact321, fact322, fact326, fact327, fact328, fact329, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact321) (dec_false fact322) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact324, fact336⟩, realises152⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact352, fact353, fact354, fact356, fact357, fact358, fact359, fact361, fact362, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact361) (dec_false fact362) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact364, fact375⟩, realises162⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared03.fact145, Shared03.fact191, Shared03.fact179, fact376, fact377, Shared03.fact223, Shared03.fact222, Shared03.fact226, Shared03.fact232, Shared03.fact201, Shared03.fact164, Shared03.fact197, fact378, fact351, Shared03.fact167, Shared03.fact139, fact379, Shared03.fact211, Shared03.fact187, Shared03.fact171, fact380, fact381, fact382, fact383, Shared03.fact199, fact384, fact330, Shared03.fact160, Shared03.fact165, Shared03.fact155, Shared03.fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared03.fact145) (dec_true Shared03.fact191) (dec_true Shared03.fact179) (dec_false fact376) (dec_false fact377) (dec_false Shared03.fact223) (dec_false Shared03.fact222) (dec_false Shared03.fact226) (dec_false Shared03.fact232) (dec_false Shared03.fact201) (dec_false Shared03.fact164) (dec_false Shared03.fact197) (dec_false fact378) (dec_true fact351) (dec_false Shared03.fact167) (dec_false Shared03.fact139) (dec_false fact379) (dec_true Shared03.fact211) (dec_false Shared03.fact187) (dec_false Shared03.fact171) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false Shared03.fact199) (dec_false fact384) (dec_false fact330) (dec_false Shared03.fact160) (dec_false Shared03.fact165) (dec_false Shared03.fact155) (dec_false Shared03.fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared03.fact135, Shared03.fact210⟩, realises174⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact144, Shared03.fact143, Shared03.fact178, fact385, fact386, Shared02.fact293, Shared02.fact299, Shared02.fact300, Shared02.fact302, Shared02.fact296, Shared02.fact277, Shared02.fact294, Shared02.fact281, fact350, Shared03.fact166, Shared03.fact138, Shared02.fact289, Shared03.fact203, Shared03.fact186, Shared02.fact285, fact247, fact387, fact388, fact389, Shared02.fact295, fact390, Shared02.fact278, Shared02.fact276, Shared02.fact279, Shared02.fact275, Shared02.fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact144) (dec_true Shared03.fact143) (dec_true Shared03.fact178) (dec_false fact385) (dec_false fact386) (dec_false Shared02.fact293) (dec_false Shared02.fact299) (dec_false Shared02.fact300) (dec_false Shared02.fact302) (dec_false Shared02.fact296) (dec_false Shared02.fact277) (dec_false Shared02.fact294) (dec_false Shared02.fact281) (dec_true fact350) (dec_false Shared03.fact166) (dec_false Shared03.fact138) (dec_false Shared02.fact289) (dec_true Shared03.fact203) (dec_false Shared03.fact186) (dec_false Shared02.fact285) (dec_false fact247) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false Shared02.fact295) (dec_false fact390) (dec_false Shared02.fact278) (dec_false Shared02.fact276) (dec_true Shared02.fact279) (dec_true Shared02.fact275) (dec_true Shared02.fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact134, Shared03.fact205⟩, realises175⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
