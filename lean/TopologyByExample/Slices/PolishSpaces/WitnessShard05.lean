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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)
private noncomputable abbrev sp1 := (TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp2 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)
private noncomputable abbrev sp3 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp4 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := (ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev sp6 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)
private noncomputable abbrev sp7 := (ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp8 := (Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)
private theorem fact0 : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ Shared03.fact257 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact4 : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_homogeneousSpace
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem fact8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := by
  have h16 : (SecondCountableTopology TopologyByExample.DisjointCubes) → (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.DisjointCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.DisjointCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared03.fact259 Shared03.fact256 h16
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.DiscreteRationalExtension := by
  have h18 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  exact h18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h20 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h20
private theorem fact12 : ¬(PreconnectedSpace (sp1)) :=
  have _h19 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h21 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition11
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h24 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition11
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact67 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ Shared03.fact232 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact18 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ Shared00.fact79 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact19 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic50 _ _ _ fact18 Shared03.fact244 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared03.fact233 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact189 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact191 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact74 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(DiscreteTopology (sp1)) :=
  propLogic53 _ _ _ Shared00.fact64 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact184 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(ContractibleSpace (sp1)) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact28 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact52 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact72 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic170 _ _ _ Shared00.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h67 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h67
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h66 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h68 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition33
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact79 Shared02.fact159 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h73 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h74 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition33
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact75 Shared03.fact241 Shared00.fact79 Shared02.fact159 Shared00.fact58 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic118 _ _ _ Shared00.fact73 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : SecondCountableTopology (sp1) :=
  propLogic50 _ _ _ Shared00.fact61 Shared03.fact223 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ Shared02.fact174 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h85 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h80 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact39 fact40 h85
  exact h80
private theorem fact42 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact63 Shared02.fact170 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact65 Shared02.fact171 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact60 Shared02.fact172 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact80 Shared02.fact190 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact57 Shared03.fact218 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact75 Shared03.fact241 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty Circle := by
  have h99 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h99
private theorem fact49 : ¬(PreconnectedSpace (sp8)) :=
  have _h100 : Nonempty Circle := condition48
  have _h101 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact50 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h104 : Nonempty Circle := condition48
  have _h105 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact51 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic47 _ _ _ Shared00.fact67 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact52 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact53 : T1Space (sp8) :=
  propLogic50 _ _ _ Shared02.fact383 Shared00.fact76 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact54 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact43 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact55 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic0 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact56 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact42 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact57 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact44 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact46 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact60 : ¬(DiscreteTopology (sp8)) :=
  propLogic53 _ _ _ Shared02.fact369 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact61 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact62 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic58 _ _ _ _ Shared00.fact59 Shared00.fact61 Shared00.fact76 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact63 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact64 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic50 _ _ _ Shared02.fact362 fact63 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact65 : ¬(ContractibleSpace (sp8)) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact66 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact67 : ¬(CompactSpace (sp8)) :=
  propLogic47 _ _ _ Shared00.fact55 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact68 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic47 _ _ _ Shared00.fact52 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact69 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic47 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact70 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic53 _ _ _ Shared01.fact35 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact71 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic55 _ _ _ Shared00.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nontrivial Circle := by
  have h150 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h150
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h151 : Nontrivial Circle := condition72
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact8 Shared00.fact79 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h157 : Nontrivial Circle := condition72
  have _h158 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact349 Shared00.fact75 Shared01.fact8 Shared00.fact79 Shared00.fact58 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic118 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : SecondCountableTopology (sp8) :=
  propLogic50 _ _ _ Shared02.fact350 Shared00.fact61 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic53 _ _ _ Shared02.fact358 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h169 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h164 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact78 fact79 h169
  exact h164
private theorem fact81 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic50 _ _ _ Shared02.fact346 Shared00.fact63 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact82 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic50 _ _ _ Shared02.fact347 Shared00.fact65 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact83 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic50 _ _ _ Shared02.fact352 Shared00.fact60 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact84 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic50 _ _ _ Shared02.fact387 Shared00.fact80 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic50 _ _ _ Shared02.fact340 Shared00.fact57 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic50 _ _ _ Shared02.fact349 Shared00.fact75 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact87 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ Shared00.fact55 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact88 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic94 _ _ _ Shared00.fact59 fact87 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact89 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact92 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ Shared00.fact79 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact93 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h203 : (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) → (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) → (T1Space TopologyByExample.DiscreteRationalExtension) → (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DiscreteRationalExtension
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := h1
      let : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := h2
      let : T1Space TopologyByExample.DiscreteRationalExtension := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder)
    have h202 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic58 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) Shared00.fact59 Shared00.fact61 Shared00.fact76 h203
    exact h202
private theorem fact99 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic94 _ _ _ Shared00.fact405 Shared00.fact375 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact100 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic3 _ _ Shared03.fact50 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact101 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic119 _ _ _ fact100 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact102 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic14 _ _ _ Shared00.fact400 fact101 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact103 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic14 _ _ _ Shared00.fact400 fact101 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact104 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ Shared01.fact146 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact105 : ParacompactSpace ℕ :=
  propLogic1 _ _ Shared03.fact45 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact106 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic50 _ _ _ fact104 fact105 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact107 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic216 _ _ _ _ fact106 Shared00.fact400 Shared00.fact363 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact108 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ _ Shared00.fact376 Shared00.fact363 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact169 Shared03.fact382 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic205 _ _ _ _ _ _ _ Shared01.fact193 Shared03.fact61 Shared01.fact180 Shared01.fact169 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact113 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact114 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic119 _ _ _ Shared01.fact191 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact115 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic94 _ _ _ Shared01.fact186 Shared01.fact169 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact116 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic3 _ _ Shared01.fact169 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact117 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic96 _ _ _ Shared01.fact175 fact116 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic218 _ _ _ _ Shared01.fact146 Shared01.fact199 fact116 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact120 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact121 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact122 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic13 _ _ _ Shared01.fact180 Shared01.fact169 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact123 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic219 _ _ _ Shared01.fact161 Shared01.fact169 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact125 : TopologyByExample.AlmostDiscreteSpace (OnePoint (ℕ)) :=
  propLogic220 _ _ _ Shared03.fact38 Shared03.fact39 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint (ℕ)) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint (ℕ))))
private theorem fact127 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic14 _ _ _ fact126 fact116 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact128 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic4 _ _ Shared03.fact50 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact129 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic216 _ _ _ _ fact105 Shared03.fact73 Shared03.fact40 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h267 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h267
private theorem fact131 : ¬(PreconnectedSpace (sp0)) :=
  have _h268 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition130
  have _h269 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact132 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h272 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition130
  have _h273 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact133 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact134 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact135 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact136 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact15 fact18 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact137 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact138 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact140 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact141 : ¬(DiscreteTopology (sp0)) :=
  propLogic36 _ _ _ Shared03.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact142 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact143 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic44 _ _ _ Shared03.fact17 fact63 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact144 : ¬(ContractibleSpace (sp0)) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact145 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact146 : ¬(CompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact147 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact52 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact148 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact149 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact150 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic46 _ _ _ Shared00.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h312 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h312
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h313 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h314 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact8 Shared00.fact79 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact154 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h319 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h320 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact10 Shared00.fact75 Shared03.fact8 Shared00.fact79 Shared03.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact155 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact156 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic35 _ _ _ Shared00.fact73 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact157 : SecondCountableTopology (sp0) :=
  propLogic44 _ _ _ Shared03.fact9 Shared00.fact61 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact158 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic36 _ _ _ Shared03.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h331 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h326 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact157 fact158 h331
  exact h326
private theorem fact160 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact18 Shared00.fact63 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact161 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact19 Shared00.fact65 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact162 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact20 Shared00.fact60 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact163 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact36 Shared00.fact80 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact164 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact7 Shared00.fact57 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact165 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic44 _ _ _ Shared03.fact10 Shared00.fact75 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty TopologyByExample.DisjointCubes := by
  have h346 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h346
private theorem fact167 : ¬(PreconnectedSpace (sp2)) :=
  have _h345 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition130
  have _h347 : Nonempty TopologyByExample.DisjointCubes := condition166
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact168 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h350 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition130
  have _h351 : Nonempty TopologyByExample.DisjointCubes := condition166
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact169 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact170 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact171 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic27 _ _ _ Shared03.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact172 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact275 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact174 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact175 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact176 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact177 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact178 : ¬(DiscreteTopology (sp2)) :=
  propLogic36 _ _ _ Shared03.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact179 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact180 : ¬(ContractibleSpace (sp2)) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact181 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact182 : ¬(CompactSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact183 : LocallyCompactSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact11 Shared03.fact261 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact184 : SigmaCompactSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact14 Shared03.fact274 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact185 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact186 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic39 _ _ _ Shared03.fact24 Shared03.fact258 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact187 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h390 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition130
  have _h391 : Nonempty TopologyByExample.DisjointCubes := condition166
  propLogic137 _ _ _ Shared03.fact12 Shared03.fact262 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact188 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact189 : SecondCountableTopology (sp2) :=
  propLogic44 _ _ _ Shared03.fact9 Shared03.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact190 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact33 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact191 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic96 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact192 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic35 _ _ _ Shared03.fact268 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact194 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic36 _ _ _ Shared03.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h408 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h405 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact189 fact194 h408
  exact h405
private theorem fact196 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact254 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact197 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact253 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact198 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact20 Shared03.fact252 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact36 Shared03.fact277 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact7 Shared03.fact247 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact201 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact10 Shared03.fact273 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty ℕ := by
  have h423 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h423
  have h422 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h423
    exact (inferInstance))
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h425 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h425
private theorem fact204 : ¬(PreconnectedSpace (sp7)) :=
  have _h424 : Nonempty ℕ := condition202
  have _h426 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h429 : Nonempty ℕ := condition202
  have _h430 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact206 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic221 _ _ _ Shared02.fact168 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact207 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic47 _ _ _ fact206 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact208 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact209 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic47 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact210 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact211 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact95 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic42 _ _ Shared03.fact233 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic47 _ _ _ fact212 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic42 _ _ Shared02.fact189 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic47 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic42 _ _ Shared02.fact191 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic47 _ _ _ fact216 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic33 _ _ Shared02.fact161 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic47 _ _ _ fact218 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic33 _ _ Shared02.fact161 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(DiscreteTopology (sp7)) :=
  propLogic47 _ _ _ fact220 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic40 _ _ Shared02.fact184 («conditional_rule.countable-power-punctiform-reflection» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact223 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic47 _ _ _ fact222 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact224 : ¬(ContractibleSpace (sp7)) :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact225 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic3 _ _ fact204 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact226 : ¬(CompactSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : LocallyCompactSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact389 Shared03.fact239 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : SigmaCompactSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact394 Shared03.fact243 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic38 _ _ Shared03.fact214 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h482 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  propLogic9 _ _ fact229 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic47 _ _ _ fact230 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic170 _ _ _ Shared03.fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h488 : Nonempty ℕ := condition202
  have _h489 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  propLogic222 _ _ _ Shared03.fact388 fact206 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact233 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact235 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ Shared02.fact159 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic97 _ _ _ _ _ _ Shared03.fact219 Shared03.fact242 fact235 Shared03.fact239 fact206 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic223 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact90 Shared03.fact242 Shared03.fact38 Shared03.fact236 fact236 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic119 _ _ _ Shared03.fact240 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : SecondCountableTopology (sp7) :=
  propLogic50 _ _ _ Shared03.fact61 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic224 _ _ _ Shared03.fact233 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic47 _ _ _ fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h510 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h503 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact240 fact242 h510
  exact h503
private theorem fact244 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic47 _ _ _ Shared03.fact231 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic47 _ _ _ Shared03.fact230 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic47 _ _ _ Shared03.fact226 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic47 _ _ _ Shared03.fact225 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact43 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic50 _ _ _ Shared03.fact90 Shared03.fact242 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition250 : Nonempty Bool := by
  have h526 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h526
  have h525 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h526
    exact (inferInstance))
  exact h525
private theorem fact251 : ¬(PreconnectedSpace (sp6)) :=
  have _h524 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h527 : Nonempty Bool := condition250
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h530 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h531 : Nonempty Bool := condition250
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact253 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic36 _ _ _ fact206 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact255 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic36 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact257 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact245 Shared03.fact163 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact258 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic36 _ _ _ fact212 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact259 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic36 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ fact216 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic36 _ _ _ fact218 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact262 : ¬(DiscreteTopology (sp6)) :=
  propLogic36 _ _ _ fact220 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic36 _ _ _ fact222 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact264 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact265 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact266 : CompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact215 Shared03.fact103 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact267 : LocallyCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact239 Shared03.fact131 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact268 : SigmaCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact243 Shared03.fact410 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic36 _ _ _ fact230 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact270 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic46 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h570 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h571 : Nonempty Bool := condition250
  propLogic137 _ _ _ fact206 Shared02.fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact273 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic45 _ _ _ _ _ _ _ _ _ _ Shared03.fact242 Shared03.fact152 Shared03.fact236 Shared03.fact98 fact236 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact275 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact240 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h583 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h582 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogic89 (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) fact235 fact206 h583
  exact h582
private theorem fact277 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ Shared03.fact215 Shared03.fact103 fact276 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact278 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic36 _ _ _ fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact231 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact280 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact230 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact226 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact282 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact225 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact219 Shared03.fact99 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact284 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact242 Shared03.fact152 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nonempty TopologyByExample.MetricFan := by
  have h601 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h601
private theorem fact286 : ¬(PreconnectedSpace (sp3)) :=
  have _h600 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h602 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic27 _ _ _ Shared02.fact60 («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic42 _ _ Shared02.fact162 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h607 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h608 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic36 _ _ _ fact287 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact289 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h611 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h612 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic36 _ _ _ fact206 («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(Subsingleton (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic136 _ _ _ fact290 Shared02.fact85 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact293 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact245 Shared02.fact87 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact294 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h623 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h624 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic36 _ _ _ fact212 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact295 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h627 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h628 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic36 _ _ _ fact214 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h631 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h632 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic36 _ _ _ fact216 («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h635 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h636 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic36 _ _ _ fact218 («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact298 : ¬(DiscreteTopology (sp3)) :=
  have _h639 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic34 _ _ fact220 («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact299 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h642 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h643 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ fact222 («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact300 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h646 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h647 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ Shared03.fact234 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact301 : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic40 _ _ Shared02.fact163 («conditional_rule.countable-power-contractible-reflection» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : ¬(ContractibleSpace (sp3)) :=
  propLogic36 _ _ _ fact301 («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic35 _ _ _ Shared02.fact73 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : ¬(CompactSpace (sp3)) :=
  have _h656 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h657 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic27 _ _ _ Shared02.fact53 («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact305 : ¬(LocallyCompactSpace (sp3)) :=
  have _h660 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h661 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic35 _ _ _ Shared02.fact47 («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact306 : SigmaCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact243 Shared02.fact84 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic39 _ _ _ fact230 Shared02.fact79 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic36 _ _ _ Shared03.fact236 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact309 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h671 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h672 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic27 _ _ _ Shared02.fact52 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic120 _ _ _ fact309 fact307 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact311 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact312 : SecondCountableTopology (sp3) :=
  propLogic29 _ _ _ Shared03.fact224 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : T2Space (sp3) :=
  propLogic29 _ _ _ Shared03.fact228 Shared02.fact69 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact314 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic86 _ _ _ _ _ fact306 fact312 fact313 fact305 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact316 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h686 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h687 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ Shared03.fact240 («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h690 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h691 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic147 _ _ _ _ _ Shared03.fact215 fact276 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h694 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h695 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ fact241 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h698 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h699 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ Shared03.fact231 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h702 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h703 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ Shared03.fact230 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h706 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h707 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ Shared03.fact226 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h710 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h711 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic31 _ _ _ Shared03.fact225 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact219 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact242 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : ¬(PreconnectedSpace (sp4)) :=
  have _h718 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h719 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h722 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h723 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic36 _ _ _ fact206 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact329 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic36 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact331 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact245 Shared02.fact87 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ fact212 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic36 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ fact216 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic36 _ _ _ fact218 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(DiscreteTopology (sp4)) :=
  propLogic36 _ _ _ fact220 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic36 _ _ _ fact222 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact339 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact340 : ¬(CompactSpace (sp4)) :=
  propLogic27 _ _ _ Shared02.fact53 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic27 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : SigmaCompactSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact243 Shared02.fact84 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic36 _ _ _ fact230 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic46 _ _ _ Shared02.fact75 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h762 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition203
  have _h763 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic171 _ _ _ _ _ fact212 Shared02.fact86 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact347 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic148 _ _ _ _ _ _ _ Shared03.fact224 Shared02.fact68 Shared02.fact54 Shared02.fact66 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact349 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact240 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : SecondCountableTopology (sp4) :=
  propLogic44 _ _ _ Shared03.fact224 Shared02.fact68 («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic36 _ _ _ fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h778 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h773 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact350 fact351 h778
  exact h773
private theorem fact353 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact231 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact354 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact230 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact226 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact225 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact219 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact242 Shared02.fact83 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition359 : Nonempty (OnePoint ℕ) := by
  have h794 : Nonempty (OnePoint ℕ) := inferInstance
  exact h794
private theorem fact360 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h793 : Nonempty ℕ := condition202
  have _h795 : Nonempty (OnePoint ℕ) := condition359
  propLogic225 _ _ _ Shared03.fact50 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty (ℕ × OnePoint ℕ) := by
  have h798 : Nonempty ℕ := condition202
  let : Nonempty ℕ := h798
  have h799 : Nonempty (OnePoint ℕ) := condition359
  let : Nonempty (OnePoint ℕ) := h799
  have h797 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := by
  have h801 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
  exact h801
private theorem fact363 : ¬(PreconnectedSpace (sp5)) :=
  have _h800 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h802 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic36 _ _ _ fact360 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact364 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h806 : Nonempty ℕ := condition202
  have _h807 : Nonempty (OnePoint ℕ) := condition359
  propLogic225 _ _ _ Shared03.fact52 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact365 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h809 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h810 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic36 _ _ _ fact364 («conditional_rule.product-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact366 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic57 _ _ Shared03.fact73 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact367 : T1Space (OnePoint ℕ) :=
  propLogic57 _ _ Shared03.fact67 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact368 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic24 _ _ _ fact366 fact367 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact369 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic40 _ _ Shared03.fact40 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact370 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic13 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact371 : ¬(LocallyConnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h824 : Nonempty ℕ := condition202
  have _h825 : Nonempty (OnePoint ℕ) := condition359
  propLogic162 _ _ _ fact370 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact372 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h827 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h828 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic36 _ _ _ fact371 («conditional_rule.product-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact373 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact374 : ¬(Subsingleton (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact375 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic136 _ _ _ fact374 Shared00.fact144 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact376 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact377 : Countable (OnePoint ℕ) :=
  propLogic57 _ _ Shared03.fact89 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact378 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogic24 _ _ _ fact377 fact367 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℕ)))
private theorem fact379 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact95 fact378 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact380 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic29 _ _ _ fact379 Shared00.fact155 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact381 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h845 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h846 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic27 _ _ _ Shared00.fact154 («conditional_rule.product-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact382 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h849 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h850 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic27 _ _ _ Shared00.fact156 («conditional_rule.product-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact383 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h853 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h854 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic27 _ _ _ Shared00.fact152 («conditional_rule.product-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact384 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic89 _ _ _ Shared00.fact126 Shared00.fact152 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact385 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h859 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h860 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic27 _ _ _ fact384 («conditional_rule.product-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact386 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h864 : Nonempty ℕ := condition202
  propLogic40 _ _ fact369 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact387 : ¬(DiscreteTopology (sp5)) :=
  have _h866 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic34 _ _ fact386 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact388 : TopologyByExample.PunctiformSpace (OnePoint ℕ) :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint ℕ)))
private theorem fact389 : TopologyByExample.PunctiformSpace (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact85 fact388 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact390 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic29 _ _ _ fact389 Shared00.fact149 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact391 : Countable (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact89 fact377 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact392 : TotallyDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact76 fact368 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact393 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  have _h879 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h880 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic208 _ _ _ _ _ _ _ _ _ _ _ _ _ fact391 fact392 Shared00.fact140 («conditional_rule.product-cds-polish-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact394 : ¬(ContractibleSpace (ℕ × OnePoint ℕ)) :=
  propLogic225 _ _ _ Shared03.fact53 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact395 : ¬(ContractibleSpace (sp5)) :=
  propLogic36 _ _ _ fact394 («conditional_rule.product-contractible» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact396 : ¬(TopologyByExample.FixedPointProperty (ℕ × OnePoint ℕ)) :=
  propLogic226 _ _ _ Shared03.fact71 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact397 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic31 _ _ _ fact396 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact398 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h892 : Nonempty ℕ := condition202
  have _h893 : Nonempty (OnePoint ℕ) := condition359
  propLogic225 _ _ _ Shared03.fact40 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact399 : ¬(CompactSpace (sp5)) :=
  have _h895 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h896 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic36 _ _ _ fact398 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact400 : ¬(LocallyCompactSpace (sp5)) :=
  have _h899 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h900 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic35 _ _ _ Shared00.fact148 («conditional_rule.product-locally-compact-factors» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact401 : ¬(SigmaCompactSpace (sp5)) :=
  have _h903 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h904 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic27 _ _ _ Shared00.fact153 («conditional_rule.product-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact402 : TopologyByExample.NowhereLocallyCompactSpace (sp5) :=
  propLogic46 _ _ _ Shared00.fact150 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact403 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic27 _ _ _ Shared00.fact145 («conditional_rule.product-has-isolated-point» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact404 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h911 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h912 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ _ fact392 Shared00.fact129 Shared00.fact146 («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact405 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact406 : TopologicalSpace.SeparableSpace (OnePoint ℕ) :=
  propLogic57 _ _ Shared03.fact90 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact407 : TopologicalSpace.SeparableSpace (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact90 fact406 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact408 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h921 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h922 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ fact392 fact407 Shared00.fact129 Shared00.fact131 Shared00.fact146 («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact405 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h928 : Nonempty ℕ := condition202
  have _h929 : Nonempty (OnePoint ℕ) := condition359
  propLogic226 _ _ _ Shared01.fact191 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact411 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h931 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h932 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic31 _ _ _ fact410 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact412 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic48 _ _ _ _ _ _ _ _ Shared03.fact38 Shared03.fact89 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact413 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact414 : SecondCountableTopology (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact61 fact413 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact415 : SecondCountableTopology (sp5) :=
  propLogic29 _ _ _ fact414 Shared00.fact131 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact416 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h944 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h945 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic35 _ _ _ Shared00.fact135 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h947 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h934 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact415 fact416 h947
  exact h934
private theorem fact418 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h949 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h950 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic35 _ _ _ Shared00.fact134 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact419 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h953 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h954 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic35 _ _ _ Shared00.fact139 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact420 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h957 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h958 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic35 _ _ _ Shared00.fact133 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact421 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h961 : Nonempty (ℕ × OnePoint ℕ) := condition361
  have _h962 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition362
  propLogic35 _ _ _ Shared00.fact132 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact422 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
private theorem fact423 : CompactSpace (OnePoint ℕ) :=
  propLogic49 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact424 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact425 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℕ) :=
  propLogic12 _ _ _ fact422 fact424 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint ℕ)))
private theorem fact426 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic11 _ _ _ Shared03.fact43 fact425 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact427 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic29 _ _ _ fact426 Shared00.fact125 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact428 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic29 _ _ _ fact407 Shared00.fact130 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact0, fact1, Shared03.fact262, fact2, fact3, Shared03.fact275, Shared03.fact271, Shared03.fact276, Shared03.fact278, Shared03.fact272, Shared03.fact255, Shared03.fact267, Shared03.fact257, fact4, fact5, Shared03.fact246, Shared03.fact261, Shared03.fact274, Shared03.fact266, Shared03.fact258, fact6, fact7, Shared03.fact251, fact8, Shared03.fact268, fact9, Shared03.fact256, Shared03.fact254, Shared03.fact253, Shared03.fact252, Shared03.fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact0) (dec_false fact1) (dec_true Shared03.fact262) (dec_false fact2) (dec_false fact3) (dec_false Shared03.fact275) (dec_false Shared03.fact271) (dec_false Shared03.fact276) (dec_false Shared03.fact278) (dec_false Shared03.fact272) (dec_false Shared03.fact255) (dec_false Shared03.fact267) (dec_false Shared03.fact257) (dec_false fact4) (dec_false fact5) (dec_false Shared03.fact246) (dec_true Shared03.fact261) (dec_true Shared03.fact274) (dec_false Shared03.fact266) (dec_false Shared03.fact258) (dec_false fact6) (dec_false fact7) (dec_false Shared03.fact251) (dec_false fact8) (dec_false Shared03.fact268) (dec_false fact9) (dec_false Shared03.fact256) (dec_false Shared03.fact254) (dec_false Shared03.fact253) (dec_true Shared03.fact252) (dec_true Shared03.fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared03.fact247, Shared03.fact273⟩, realises61⟩
-- 0000010000000000000100000001111: sum(discrete-rational-extension, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(PreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact12, fact13, fact14, fact15, fact17, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact16, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact34, fact35, fact36, fact37, fact38, fact41, fact40, fact42, fact43, fact44, fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013790240 : Nat).testBit i.val) :=
  Core.mk_realises 2013790240 (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact16) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact41) (dec_false fact40) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact46, fact47⟩, realises127⟩
-- 0000000000001000000100000001111: sum(circle, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact49, fact50, fact51, fact52, fact55, fact54, fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact73, fact74, fact75, fact76, fact77, fact80, fact79, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  Core.mk_realises 2013794304 (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact55) (dec_false fact54) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact79) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_true fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact85, fact86⟩, realises128⟩
-- 0000011110011000000100000111111: discrete-rational-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact88, fact89, Shared00.fact67, fact90, fact91, fact18, Shared00.fact79, Shared00.fact78, Shared00.fact59, Shared00.fact74, Shared00.fact64, fact92, fact63, fact93, fact94, Shared00.fact55, Shared00.fact52, Shared00.fact54, Shared00.fact72, Shared00.fact66, fact95, fact96, Shared00.fact58, fact97, Shared00.fact73, fact98, fact62, Shared00.fact63, Shared00.fact65, Shared00.fact60, Shared00.fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact88) (dec_false fact89) (dec_false Shared00.fact67) (dec_false fact90) (dec_false fact91) (dec_true fact18) (dec_true Shared00.fact79) (dec_true Shared00.fact78) (dec_true Shared00.fact59) (dec_false Shared00.fact74) (dec_false Shared00.fact64) (dec_true fact92) (dec_true fact63) (dec_false fact93) (dec_false fact94) (dec_false Shared00.fact55) (dec_false Shared00.fact52) (dec_false Shared00.fact54) (dec_false Shared00.fact72) (dec_true Shared00.fact66) (dec_false fact95) (dec_false fact96) (dec_false Shared00.fact58) (dec_false fact97) (dec_false Shared00.fact73) (dec_true fact98) (dec_true fact62) (dec_true Shared00.fact63) (dec_true Shared00.fact65) (dec_true Shared00.fact60) (dec_true Shared00.fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨Shared00.fact57, Shared00.fact75⟩, realises166⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact99, fact102, Shared00.fact396, fact103, fact107, Shared00.fact408, Shared00.fact405, Shared00.fact411, Shared00.fact383, Shared00.fact400, Shared00.fact375, Shared00.fact399, Shared00.fact380, fact108, fact109, Shared00.fact363, Shared00.fact392, Shared00.fact404, Shared00.fact397, Shared00.fact381, fact110, fact111, fact112, fact113, fact114, Shared00.fact388, Shared00.fact376, Shared00.fact373, Shared00.fact378, Shared00.fact371, Shared00.fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact99) (dec_false fact102) (dec_false Shared00.fact396) (dec_false fact103) (dec_false fact107) (dec_true Shared00.fact408) (dec_true Shared00.fact405) (dec_true Shared00.fact411) (dec_true Shared00.fact383) (dec_true Shared00.fact400) (dec_false Shared00.fact375) (dec_true Shared00.fact399) (dec_true Shared00.fact380) (dec_false fact108) (dec_false fact109) (dec_false Shared00.fact363) (dec_true Shared00.fact392) (dec_true Shared00.fact404) (dec_false Shared00.fact397) (dec_true Shared00.fact381) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true Shared00.fact388) (dec_true Shared00.fact376) (dec_true Shared00.fact373) (dec_true Shared00.fact378) (dec_true Shared00.fact371) (dec_true Shared00.fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared00.fact369, Shared00.fact402⟩, realises171⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact115, fact117, Shared01.fact187, fact118, fact119, Shared01.fact175, Shared01.fact186, Shared01.fact202, Shared01.fact201, Shared01.fact180, Shared01.fact169, Shared01.fact189, Shared01.fact178, fact120, fact121, Shared01.fact146, Shared01.fact185, Shared01.fact196, Shared01.fact181, Shared01.fact182, fact122, fact123, fact124, fact127, Shared01.fact192, Shared01.fact183, Shared01.fact149, Shared01.fact166, Shared01.fact172, Shared01.fact163, Shared01.fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact115) (dec_false fact117) (dec_false Shared01.fact187) (dec_false fact118) (dec_false fact119) (dec_true Shared01.fact175) (dec_true Shared01.fact186) (dec_true Shared01.fact202) (dec_true Shared01.fact201) (dec_true Shared01.fact180) (dec_false Shared01.fact169) (dec_true Shared01.fact189) (dec_true Shared01.fact178) (dec_false fact120) (dec_false fact121) (dec_true Shared01.fact146) (dec_true Shared01.fact185) (dec_true Shared01.fact196) (dec_false Shared01.fact181) (dec_true Shared01.fact182) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact127) (dec_false Shared01.fact192) (dec_true Shared01.fact183) (dec_true Shared01.fact149) (dec_true Shared01.fact166) (dec_true Shared01.fact172) (dec_true Shared01.fact163) (dec_true Shared01.fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared01.fact152, Shared01.fact195⟩, realises175⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared03.fact50, Shared03.fact52, Shared03.fact388, fact128, fact129, Shared03.fact95, Shared03.fact76, Shared03.fact75, Shared03.fact57, Shared03.fact73, Shared03.fact38, Shared03.fact85, Shared03.fact379, Shared03.fact53, Shared03.fact71, Shared03.fact40, Shared03.fact389, Shared03.fact394, Shared01.fact326, Shared03.fact382, Shared00.fact28, Shared00.fact4, Shared03.fact368, Shared03.fact381, Shared01.fact191, Shared00.fact33, Shared03.fact60, Shared03.fact372, Shared03.fact376, Shared03.fact370, Shared03.fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared03.fact50) (dec_false Shared03.fact52) (dec_true Shared03.fact388) (dec_false fact128) (dec_false fact129) (dec_true Shared03.fact95) (dec_true Shared03.fact76) (dec_true Shared03.fact75) (dec_true Shared03.fact57) (dec_true Shared03.fact73) (dec_true Shared03.fact38) (dec_true Shared03.fact85) (dec_true Shared03.fact379) (dec_false Shared03.fact53) (dec_false Shared03.fact71) (dec_false Shared03.fact40) (dec_true Shared03.fact389) (dec_true Shared03.fact394) (dec_false Shared01.fact326) (dec_true Shared03.fact382) (dec_true Shared00.fact28) (dec_true Shared00.fact4) (dec_true Shared03.fact368) (dec_true Shared03.fact381) (dec_false Shared01.fact191) (dec_true Shared00.fact33) (dec_true Shared03.fact60) (dec_true Shared03.fact372) (dec_true Shared03.fact376) (dec_true Shared03.fact370) (dec_true Shared03.fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared03.fact43, Shared03.fact90⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact152, fact153, fact154, fact155, fact156, fact159, fact158, fact160, fact161, fact162, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact159) (dec_false fact158) (dec_true fact160) (dec_true fact161) (dec_true fact162) (dec_true fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact164, fact165⟩, realises199⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨fact167, fact168, fact169, fact170, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact171, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact191, fact192, fact193, fact195, fact194, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact171) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨fact200, fact201⟩, realises200⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact204, fact205, fact207, fact208, fact210, fact211, fact213, fact215, fact217, fact219, fact221, fact223, fact209, fact224, fact225, fact226, fact227, fact228, fact231, fact232, fact233, fact234, fact237, fact238, fact239, fact243, fact242, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false fact204) (dec_false fact205) (dec_false fact207) (dec_false fact208) (dec_false fact210) (dec_true fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_false fact223) (dec_false fact209) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact243) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720928 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact248, fact249⟩, realises205⟩
-- 0000010000000001110100000000000: sum(countable-power-pseudo-arc, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) := ⟨fact251, fact252, fact253, fact254, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact255, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact277, fact278, fact279, fact280, fact281, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) = (fun i ↦ (753696 : Nat).testBit i.val) :=
  Core.mk_realises 753696 (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact255) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753696 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact283, fact284⟩, realises206⟩
-- 0000010000000000010000000000000: product(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact286, fact288, fact289, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact310, fact311, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact286) (dec_false fact288) (dec_false fact289) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact310) (dec_false fact311) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact323, fact324⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact325, fact326, fact327, fact328, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact329, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact352, fact351, fact353, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact329) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact352) (dec_false fact351) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact357, fact358⟩, realises208⟩
-- 0000010000011000001000000000000: product(discrete-naturals-times-opc-discrete-naturals, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact363, fact365, fact372, fact375, fact376, fact380, fact381, fact382, fact383, fact385, fact387, fact390, fact393, fact395, fact397, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact408, fact409, fact411, fact417, fact416, fact418, fact419, fact420, fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (268320 : Nat).testBit i.val) :=
  Core.mk_realises 268320 (dec_false fact363) (dec_false fact365) (dec_false fact372) (dec_false fact375) (dec_false fact376) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_true fact390) (dec_true fact393) (dec_false fact395) (dec_false fact397) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact408) (dec_false fact409) (dec_false fact411) (dec_false fact417) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268320 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact427, fact428⟩, realises232⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
