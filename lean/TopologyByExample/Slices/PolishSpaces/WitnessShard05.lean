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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
private noncomputable abbrev sp0 := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev sp1 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)
private noncomputable abbrev sp2 := (TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp3 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)
private noncomputable abbrev sp4 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)
private noncomputable abbrev sp7 := (ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp8 := (Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)
private theorem fact0 : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ Shared03.fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact4 : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_homogeneousSpace
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem fact8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DisjointCubes)))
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
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared03.fact44 Shared03.fact41 h16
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
private theorem fact12 : ¬(PreconnectedSpace (sp2)) :=
  have _h19 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h21 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition11
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h24 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition11
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact55 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic48 _ _ _ Shared03.fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact18 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ Shared00.fact64 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact19 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic46 _ _ _ fact18 Shared03.fact28 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact18 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact364 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact366 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact58 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(DiscreteTopology (sp2)) :=
  propLogic49 _ _ _ Shared00.fact52 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact360 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact28 : ¬(CompactSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact38 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact40 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact56 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic166 _ _ _ Shared00.fact54 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h67 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h67
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h66 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h68 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition33
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact64 Shared03.fact343 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h73 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h74 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition33
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact59 Shared03.fact25 Shared00.fact64 Shared03.fact343 Shared00.fact46 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic117 _ _ _ Shared00.fact57 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : SecondCountableTopology (sp2) :=
  propLogic46 _ _ _ Shared00.fact49 Shared03.fact9 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ Shared03.fact351 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h85 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h80 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact39 fact40 h85
  exact h80
private theorem fact42 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic46 _ _ _ Shared00.fact51 Shared03.fact347 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic46 _ _ _ Shared00.fact53 Shared03.fact348 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic46 _ _ _ Shared00.fact48 Shared03.fact349 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic46 _ _ _ Shared00.fact65 Shared03.fact365 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic46 _ _ _ Shared00.fact42 Shared03.fact4 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic46 _ _ _ Shared00.fact59 Shared03.fact25 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty Circle := by
  have h99 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h99
private theorem fact49 : ¬(PreconnectedSpace (sp8)) :=
  have _h100 : Nonempty Circle := condition48
  have _h101 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact50 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h104 : Nonempty Circle := condition48
  have _h105 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact51 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic48 _ _ _ Shared00.fact55 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact52 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact53 : T1Space (sp8) :=
  propLogic46 _ _ _ Shared01.fact110 Shared00.fact61 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact54 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact112 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact55 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic19 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact56 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact111 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact57 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact113 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact115 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact107 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact60 : ¬(DiscreteTopology (sp8)) :=
  propLogic49 _ _ _ Shared01.fact90 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact61 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact105 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact62 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic25 _ _ _ _ Shared00.fact47 Shared00.fact49 Shared00.fact61 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact63 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact64 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic46 _ _ _ Shared01.fact97 fact63 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact65 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact66 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact67 : ¬(CompactSpace (sp8)) :=
  propLogic48 _ _ _ Shared00.fact41 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact68 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic48 _ _ _ Shared00.fact38 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact69 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic48 _ _ _ Shared00.fact40 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact70 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic49 _ _ _ Shared01.fact104 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact71 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic89 _ _ _ Shared00.fact54 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nontrivial Circle := by
  have h150 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h150
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h151 : Nontrivial Circle := condition72
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic137 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact80 Shared00.fact64 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h157 : Nontrivial Circle := condition72
  have _h158 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact86 Shared00.fact59 Shared01.fact80 Shared00.fact64 Shared00.fact46 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic117 _ _ _ Shared01.fact106 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : SecondCountableTopology (sp8) :=
  propLogic46 _ _ _ Shared01.fact87 Shared00.fact49 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic49 _ _ _ Shared01.fact91 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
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
  have h164 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact78 fact79 h169
  exact h164
private theorem fact81 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic46 _ _ _ Shared01.fact83 Shared00.fact51 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact82 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic46 _ _ _ Shared01.fact84 Shared00.fact53 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact83 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic46 _ _ _ Shared01.fact88 Shared00.fact48 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact84 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic46 _ _ _ Shared01.fact114 Shared00.fact65 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic46 _ _ _ Shared01.fact76 Shared00.fact42 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic46 _ _ _ Shared01.fact86 Shared00.fact59 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact87 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ Shared00.fact41 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact88 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic23 _ _ _ Shared00.fact47 fact87 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact89 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact88 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact92 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ Shared00.fact64 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact93 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact89 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact88 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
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
    have h202 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic25 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) Shared00.fact47 Shared00.fact49 Shared00.fact61 h203
    exact h202
private theorem fact99 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic23 _ _ _ Shared01.fact418 Shared01.fact393 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact100 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic7 _ _ Shared02.fact12 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact101 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic105 _ _ _ fact100 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact102 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic15 _ _ _ Shared01.fact414 fact101 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact103 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic15 _ _ _ Shared01.fact414 fact101 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact104 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ Shared01.fact116 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact105 : ParacompactSpace ℕ :=
  propLogic0 _ _ Shared03.fact181 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact106 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic46 _ _ _ fact104 fact105 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact107 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic70 _ _ _ _ fact106 Shared01.fact414 Shared01.fact388 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact108 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic33 _ _ _ Shared01.fact394 Shared01.fact388 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact137 Shared03.fact209 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic204 _ _ _ _ _ _ _ Shared01.fact125 Shared03.fact179 Shared01.fact143 Shared01.fact137 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact113 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact114 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic105 _ _ _ Shared02.fact160 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact115 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared01.fact150 Shared01.fact137 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact116 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic7 _ _ Shared01.fact137 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact117 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic96 _ _ _ Shared01.fact160 fact116 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic215 _ _ _ _ Shared01.fact116 Shared01.fact122 fact116 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact120 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact121 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact122 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic18 _ _ _ Shared01.fact143 Shared01.fact137 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact123 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic216 _ _ _ Shared01.fact129 Shared01.fact137 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (OnePoint (ℕ))))
private theorem fact126 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic6 _ _ Shared02.fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact127 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic70 _ _ _ _ fact105 Shared03.fact188 Shared03.fact148 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h263 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h263
private theorem fact129 : ¬(PreconnectedSpace (sp1)) :=
  have _h264 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition128
  have _h265 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact130 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h268 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition128
  have _h269 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact131 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact341 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact133 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact134 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact352 fact18 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact135 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact374 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact136 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact395 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact137 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact138 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact382 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact139 : ¬(DiscreteTopology (sp1)) :=
  propLogic43 _ _ _ Shared02.fact342 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact140 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact375 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact141 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic38 _ _ _ Shared02.fact373 fact63 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact142 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact144 : ¬(CompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared00.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact145 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared00.fact38 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact146 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared00.fact40 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact370 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact148 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic107 _ _ _ Shared00.fact54 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h308 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h308
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h309 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition149
  have _h310 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact351 Shared00.fact64 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact151 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact152 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h315 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition149
  have _h316 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact385 Shared00.fact59 Shared02.fact351 Shared00.fact64 Shared00.fact15 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact153 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact154 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic77 _ _ _ Shared00.fact57 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact155 : SecondCountableTopology (sp1) :=
  propLogic38 _ _ _ Shared02.fact372 Shared00.fact49 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact156 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic43 _ _ _ Shared02.fact344 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h327 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h322 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact155 fact156 h327
  exact h322
private theorem fact158 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact20 Shared00.fact51 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact159 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact21 Shared00.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact160 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact22 Shared00.fact48 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact161 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact36 Shared00.fact65 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact162 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact321 Shared00.fact42 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact163 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact385 Shared00.fact59 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty TopologyByExample.DisjointCubes := by
  have h342 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h342
private theorem fact165 : ¬(PreconnectedSpace (sp3)) :=
  have _h341 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition128
  have _h343 : Nonempty TopologyByExample.DisjointCubes := condition164
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact166 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h346 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition128
  have _h347 : Nonempty TopologyByExample.DisjointCubes := condition164
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact167 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact341 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact168 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact169 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic44 _ _ _ Shared03.fact42 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact170 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact169 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact171 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact61 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact172 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact374 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact173 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact395 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact175 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact382 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact176 : ¬(DiscreteTopology (sp3)) :=
  propLogic43 _ _ _ Shared02.fact342 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact177 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact375 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact178 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact179 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact180 : ¬(CompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact181 : LocallyCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact361 Shared03.fact46 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact182 : SigmaCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact369 Shared03.fact51 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact183 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact370 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact184 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic40 _ _ _ Shared02.fact356 Shared03.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact185 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h386 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition128
  have _h387 : Nonempty TopologyByExample.DisjointCubes := condition164
  propLogic135 _ _ _ Shared02.fact341 Shared03.fact47 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact186 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact187 : SecondCountableTopology (sp3) :=
  propLogic38 _ _ _ Shared02.fact372 Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact188 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic43 _ _ _ Shared02.fact377 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact189 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic96 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact190 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact191 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic77 _ _ _ Shared03.fact56 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact192 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic43 _ _ _ Shared02.fact344 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h404 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h401 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact187 fact192 h404
  exact h401
private theorem fact194 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact39 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact195 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact38 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact196 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic38 _ _ _ Shared00.fact22 Shared03.fact37 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact197 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic38 _ _ _ Shared00.fact36 Shared03.fact63 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact198 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact321 Shared03.fact30 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact199 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact385 Shared03.fact60 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition200 : Nonempty ℕ := by
  have h419 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h419
  have h418 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h419
    exact (inferInstance))
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h421 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h421
private theorem fact202 : ¬(PreconnectedSpace (sp7)) :=
  have _h420 : Nonempty ℕ := condition200
  have _h422 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact203 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h425 : Nonempty ℕ := condition200
  have _h426 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact204 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic217 _ _ _ Shared03.fact345 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact205 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact204 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact206 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact207 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic48 _ _ _ Shared03.fact19 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact208 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact209 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic46 _ _ _ Shared03.fact224 Shared03.fact29 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact210 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ Shared03.fact18 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact211 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact210 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ Shared03.fact364 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic48 _ _ _ fact212 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact214 : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ Shared03.fact366 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact214 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic39 _ _ Shared03.fact358 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic48 _ _ _ fact216 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact218 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic39 _ _ Shared03.fact358 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(DiscreteTopology (sp7)) :=
  propLogic48 _ _ _ fact218 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact220 : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic10 _ _ _ Shared03.fact1 fact210 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact221 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic48 _ _ _ fact220 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact222 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact223 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact202 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact224 : ¬(CompactSpace (sp7)) :=
  propLogic49 _ _ _ Shared03.fact148 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : LocallyCompactSpace (sp7) :=
  propLogic46 _ _ _ Shared03.fact199 Shared03.fact23 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : SigmaCompactSpace (sp7) :=
  propLogic46 _ _ _ Shared03.fact219 Shared03.fact27 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ Shared03.fact355 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : BaireSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ Shared03.fact5 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(Subsingleton (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic7 _ _ fact218 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic13 _ _ _ _ _ fact227 fact228 Shared03.fact27 fact229 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic48 _ _ _ fact230 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic166 _ _ _ Shared03.fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h487 : Nonempty ℕ := condition200
  have _h488 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  propLogic218 _ _ _ Shared03.fact198 fact204 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact235 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ Shared03.fact343 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic3 _ _ _ _ _ _ Shared03.fact5 Shared03.fact26 fact235 Shared03.fact23 fact204 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact217 Shared03.fact26 Shared03.fact146 Shared03.fact21 fact236 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic105 _ _ _ Shared03.fact24 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : SecondCountableTopology (sp7) :=
  propLogic46 _ _ _ Shared03.fact179 Shared03.fact10 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic220 _ _ _ Shared03.fact18 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic48 _ _ _ fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h509 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h502 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact240 fact242 h509
  exact h502
private theorem fact244 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact16 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact15 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact12 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact11 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic46 _ _ _ Shared03.fact153 Shared03.fact5 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic46 _ _ _ Shared03.fact217 Shared03.fact26 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition250 : Nonempty Bool := by
  have h525 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h525
  have h524 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h525
    exact (inferInstance))
  exact h524
private theorem fact251 : ¬(PreconnectedSpace (sp6)) :=
  have _h523 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h526 : Nonempty Bool := condition250
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h529 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h530 : Nonempty Bool := condition250
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact253 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic43 _ _ _ fact204 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact255 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic43 _ _ _ Shared03.fact19 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact257 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact29 Shared03.fact104 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact258 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic43 _ _ _ fact210 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact259 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic43 _ _ _ fact212 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ fact214 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic43 _ _ _ fact216 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact262 : ¬(DiscreteTopology (sp6)) :=
  propLogic43 _ _ _ fact218 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic43 _ _ _ fact220 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact264 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact265 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact251 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact266 : CompactSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact1 Shared03.fact69 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact267 : LocallyCompactSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact23 Shared03.fact90 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact268 : SigmaCompactSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact27 Shared03.fact100 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic43 _ _ _ fact230 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact270 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic107 _ _ _ Shared03.fact87 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h569 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h570 : Nonempty Bool := condition250
  propLogic135 _ _ _ fact204 Shared03.fact91 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact273 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact26 Shared03.fact99 Shared03.fact21 Shared03.fact70 fact236 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact275 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic81 _ _ _ Shared03.fact24 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h582 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h581 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogic12 (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) fact235 fact204 h582
  exact h581
private theorem fact277 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact1 Shared03.fact69 fact276 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact278 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic43 _ _ _ fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact16 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact280 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact15 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact12 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact282 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact11 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact5 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact284 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact26 Shared03.fact99 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nonempty TopologyByExample.MetricFan := by
  have h600 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h600
private theorem fact286 : ¬(PreconnectedSpace (sp4)) :=
  have _h599 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h601 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic44 _ _ _ Shared00.fact111 («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ Shared03.fact359 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h606 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h607 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic43 _ _ _ fact287 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact289 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h610 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h611 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic43 _ _ _ fact204 («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic113 _ _ _ fact229 Shared00.fact136 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact291 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact292 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic21 _ _ _ Shared03.fact29 Shared01.fact249 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact293 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h620 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h621 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic43 _ _ _ fact210 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact294 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h624 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h625 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic43 _ _ _ fact212 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h628 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h629 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic43 _ _ _ fact214 («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h632 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h633 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic43 _ _ _ fact216 («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact297 : ¬(DiscreteTopology (sp4)) :=
  have _h636 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic80 _ _ fact218 («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact298 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h639 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h640 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ fact220 («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact299 : SigmaCompactSpace (sp4) :=
  propLogic21 _ _ _ Shared03.fact27 Shared01.fact219 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact300 : RegularSpace (sp4) :=
  propLogic21 _ _ _ Shared03.fact14 Shared00.fact132 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact301 : T1Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ Shared03.fact362 («conditional_rule.countable-power-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : T1Space (sp4) :=
  propLogic21 _ _ _ fact301 Shared01.fact246 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h652 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h653 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ Shared03.fact16 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic32 _ _ _ _ _ fact299 fact300 fact302 fact303 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact305 : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(ContractibleSpace (sp4)) :=
  propLogic43 _ _ _ fact305 («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic77 _ _ _ Shared00.fact123 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : ¬(CompactSpace (sp4)) :=
  have _h663 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h664 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic44 _ _ _ Shared01.fact207 («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact309 : ¬(LocallyCompactSpace (sp4)) :=
  have _h667 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h668 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic77 _ _ _ Shared01.fact226 («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic40 _ _ _ fact230 Shared01.fact240 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic43 _ _ _ Shared03.fact21 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact312 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h676 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h677 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic44 _ _ _ Shared01.fact206 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic119 _ _ _ fact312 fact310 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
private theorem fact314 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact315 : SecondCountableTopology (sp4) :=
  propLogic21 _ _ _ Shared03.fact10 Shared01.fact222 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : T2Space (sp4) :=
  propLogic21 _ _ _ fact227 Shared01.fact224 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic78 _ _ _ _ _ fact299 fact315 fact316 fact309 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact318 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact319 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h691 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h692 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ Shared03.fact24 («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h695 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h696 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic145 _ _ _ _ _ Shared03.fact1 fact276 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h699 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h700 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ fact241 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h703 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h704 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ Shared03.fact15 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h707 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h708 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ Shared03.fact12 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h711 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h712 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic81 _ _ _ Shared03.fact11 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic21 _ _ _ Shared03.fact5 Shared01.fact213 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic21 _ _ _ Shared03.fact26 Shared01.fact244 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(PreconnectedSpace (sp5)) :=
  have _h719 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h720 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h723 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h724 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic43 _ _ _ fact204 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact327 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact331 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic43 _ _ _ Shared03.fact19 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact331 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact333 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic38 _ _ _ Shared03.fact29 Shared01.fact249 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic43 _ _ _ fact210 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic43 _ _ _ fact212 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ fact214 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic43 _ _ _ fact216 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(DiscreteTopology (sp5)) :=
  propLogic43 _ _ _ fact218 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic43 _ _ _ fact220 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact328 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact341 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact327 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact342 : ¬(CompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared01.fact207 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared01.fact226 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : SigmaCompactSpace (sp5) :=
  propLogic38 _ _ _ Shared03.fact27 Shared01.fact219 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic43 _ _ _ fact230 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic107 _ _ _ Shared00.fact125 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact347 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h763 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition201
  have _h764 : Nonempty TopologyByExample.MetricFan := condition285
  propLogic168 _ _ _ _ _ fact210 Shared01.fact247 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact349 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact10 Shared01.fact222 Shared01.fact211 Shared00.fact116 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact348 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact351 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic81 _ _ _ Shared03.fact24 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact352 : SecondCountableTopology (sp5) :=
  propLogic38 _ _ _ Shared03.fact10 Shared01.fact222 («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic43 _ _ _ fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h779 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h774 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact352 fact353 h779
  exact h774
private theorem fact355 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact16 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact15 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact12 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ Shared03.fact11 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic38 _ _ _ Shared03.fact5 Shared01.fact213 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic38 _ _ _ Shared03.fact26 Shared01.fact244 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty (ℕ → Bool) := by
  have h795 : Nonempty (ℕ → Bool) := inferInstance
  exact h795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h796 : Nonempty (ℕ → Bool) := condition361
  let : Nonempty (ℕ → Bool) := h796
  have h797 : Nonempty ℕ := condition200
  let : Nonempty ℕ := h797
  have h794 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h798 : Nonempty ((ℕ → Bool) × (ℕ)) := condition362
  let : Nonempty ((ℕ → Bool) × (ℕ)) := h798
  have h793 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
  have h801 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition128
  let : Nonempty TopologyByExample.SineInsertionConstruction.Space := h801
  have h800 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h800
private theorem fact365 : ¬(PreconnectedSpace (sp0)) :=
  have _h799 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition363
  have _h802 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition364
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact366 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h805 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition363
  have _h806 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition364
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact367 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact365 («conditional_rule.sum-locally-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact368 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact369 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic48 _ _ _ Shared02.fact350 («conditional_rule.sum-has-countable-dispersion-set» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact370 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact371 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic46 _ _ _ Shared01.fact453 Shared02.fact394 («conditional_rule.sum-totally-path-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact372 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact391 («conditional_rule.sum-totally-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact373 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact396 («conditional_rule.sum-totally-separated» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact399 («conditional_rule.sum-zero-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact383 («conditional_rule.sum-scattered» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact376 : ¬(DiscreteTopology (sp0)) :=
  propLogic48 _ _ _ Shared02.fact343 («conditional_rule.sum-discrete» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact377 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact379 («conditional_rule.sum-punctiform» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact378 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact379 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact365 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact380 : ¬(CompactSpace (sp0)) :=
  propLogic49 _ _ _ Shared01.fact425 («conditional_rule.sum-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact381 : LocallyCompactSpace (sp0) :=
  propLogic46 _ _ _ Shared01.fact441 Shared02.fact364 («conditional_rule.sum-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact382 : SigmaCompactSpace (sp0) :=
  propLogic46 _ _ _ Shared01.fact450 Shared02.fact390 («conditional_rule.sum-sigma-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact383 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact371 («conditional_rule.sum-nowhere-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact384 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic50 _ _ _ Shared01.fact437 Shared02.fact359 («conditional_rule.sum-has-isolated-point-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact385 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact378 («conditional_rule.sum-open-orbits» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact386 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact385 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp0)))
private theorem fact387 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact388 : SecondCountableTopology (sp0) :=
  propLogic46 _ _ _ Shared01.fact444 Shared02.fact384 («conditional_rule.sum-second-countable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact389 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic96 _ _ _ fact388 fact385 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact390 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact391 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic105 _ _ _ Shared02.fact381 («conditional_rule.sum-not-rigid-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact392 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic48 _ _ _ Shared02.fact345 («conditional_rule.sum-embeddable-in-real-line» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h861 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h858 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact388 fact392 h861
  exact h858
private theorem fact394 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact340 («conditional_rule.sum-dim-at-most-one» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact395 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact346 («conditional_rule.sum-finite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact396 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact335 («conditional_rule.sum-countable-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact397 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact397 («conditional_rule.sum-weakly-infinite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic46 _ _ _ Shared01.fact431 Shared02.fact327 («conditional_rule.sum-completely-metrizable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact399 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic46 _ _ _ Shared01.fact447 Shared02.fact388 («conditional_rule.sum-separable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact0, fact1, Shared03.fact47, fact2, fact3, Shared03.fact61, Shared03.fact58, Shared03.fact62, Shared03.fact64, Shared03.fact59, Shared03.fact40, Shared03.fact55, Shared03.fact42, fact4, fact5, Shared03.fact32, Shared03.fact46, Shared03.fact51, Shared03.fact54, Shared03.fact43, fact6, fact7, Shared03.fact36, fact8, Shared03.fact56, fact9, Shared03.fact41, Shared03.fact39, Shared03.fact38, Shared03.fact37, Shared03.fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact0) (dec_false fact1) (dec_true Shared03.fact47) (dec_false fact2) (dec_false fact3) (dec_false Shared03.fact61) (dec_false Shared03.fact58) (dec_false Shared03.fact62) (dec_false Shared03.fact64) (dec_false Shared03.fact59) (dec_false Shared03.fact40) (dec_false Shared03.fact55) (dec_false Shared03.fact42) (dec_false fact4) (dec_false fact5) (dec_false Shared03.fact32) (dec_true Shared03.fact46) (dec_true Shared03.fact51) (dec_false Shared03.fact54) (dec_false Shared03.fact43) (dec_false fact6) (dec_false fact7) (dec_false Shared03.fact36) (dec_false fact8) (dec_false Shared03.fact56) (dec_false fact9) (dec_false Shared03.fact41) (dec_false Shared03.fact39) (dec_false Shared03.fact38) (dec_true Shared03.fact37) (dec_true Shared03.fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared03.fact30, Shared03.fact60⟩, realises61⟩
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
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact88, fact89, Shared00.fact55, fact90, fact91, fact18, Shared00.fact64, Shared00.fact63, Shared00.fact47, Shared00.fact58, Shared00.fact52, fact92, fact63, fact93, fact94, Shared00.fact41, Shared00.fact38, Shared00.fact40, Shared00.fact56, Shared00.fact54, fact95, fact96, Shared00.fact46, fact97, Shared00.fact57, fact98, fact62, Shared00.fact51, Shared00.fact53, Shared00.fact48, Shared00.fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact88) (dec_false fact89) (dec_false Shared00.fact55) (dec_false fact90) (dec_false fact91) (dec_true fact18) (dec_true Shared00.fact64) (dec_true Shared00.fact63) (dec_true Shared00.fact47) (dec_false Shared00.fact58) (dec_false Shared00.fact52) (dec_true fact92) (dec_true fact63) (dec_false fact93) (dec_false fact94) (dec_false Shared00.fact41) (dec_false Shared00.fact38) (dec_false Shared00.fact40) (dec_false Shared00.fact56) (dec_true Shared00.fact54) (dec_false fact95) (dec_false fact96) (dec_false Shared00.fact46) (dec_false fact97) (dec_false Shared00.fact57) (dec_true fact98) (dec_true fact62) (dec_true Shared00.fact51) (dec_true Shared00.fact53) (dec_true Shared00.fact48) (dec_true Shared00.fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨Shared00.fact42, Shared00.fact59⟩, realises166⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact99, fact102, Shared01.fact407, fact103, fact107, Shared01.fact420, Shared01.fact418, Shared01.fact421, Shared01.fact400, Shared01.fact414, Shared01.fact393, Shared01.fact413, Shared01.fact396, fact108, fact109, Shared01.fact388, Shared01.fact406, Shared01.fact417, Shared01.fact409, Shared01.fact399, fact110, fact111, fact112, fact113, fact114, Shared01.fact403, Shared01.fact394, Shared01.fact392, Shared01.fact395, Shared01.fact391, Shared01.fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact99) (dec_false fact102) (dec_false Shared01.fact407) (dec_false fact103) (dec_false fact107) (dec_true Shared01.fact420) (dec_true Shared01.fact418) (dec_true Shared01.fact421) (dec_true Shared01.fact400) (dec_true Shared01.fact414) (dec_false Shared01.fact393) (dec_true Shared01.fact413) (dec_true Shared01.fact396) (dec_false fact108) (dec_false fact109) (dec_false Shared01.fact388) (dec_true Shared01.fact406) (dec_true Shared01.fact417) (dec_false Shared01.fact409) (dec_true Shared01.fact399) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true Shared01.fact403) (dec_true Shared01.fact394) (dec_true Shared01.fact392) (dec_true Shared01.fact395) (dec_true Shared01.fact391) (dec_true Shared01.fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared01.fact390, Shared01.fact415⟩, realises171⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact115, fact117, Shared01.fact151, fact118, fact119, Shared01.fact160, Shared01.fact150, Shared01.fact163, Shared01.fact162, Shared01.fact143, Shared01.fact137, Shared01.fact153, Shared01.fact141, fact120, fact121, Shared01.fact116, Shared01.fact147, Shared01.fact157, Shared01.fact144, Shared01.fact145, fact122, fact123, fact124, fact125, Shared01.fact154, Shared01.fact146, Shared01.fact124, Shared01.fact134, Shared01.fact139, Shared01.fact132, Shared01.fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact115) (dec_false fact117) (dec_false Shared01.fact151) (dec_false fact118) (dec_false fact119) (dec_true Shared01.fact160) (dec_true Shared01.fact150) (dec_true Shared01.fact163) (dec_true Shared01.fact162) (dec_true Shared01.fact143) (dec_false Shared01.fact137) (dec_true Shared01.fact153) (dec_true Shared01.fact141) (dec_false fact120) (dec_false fact121) (dec_true Shared01.fact116) (dec_true Shared01.fact147) (dec_true Shared01.fact157) (dec_false Shared01.fact144) (dec_true Shared01.fact145) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false Shared01.fact154) (dec_true Shared01.fact146) (dec_true Shared01.fact124) (dec_true Shared01.fact134) (dec_true Shared01.fact139) (dec_true Shared01.fact132) (dec_true Shared01.fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared01.fact128, Shared01.fact156⟩, realises175⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact12, Shared02.fact14, Shared03.fact198, fact126, fact127, Shared03.fact224, Shared03.fact191, Shared03.fact190, Shared03.fact175, Shared03.fact188, Shared03.fact146, Shared02.fact50, Shared03.fact449, Shared02.fact147, Shared02.fact37, Shared03.fact148, Shared03.fact199, Shared03.fact219, Shared03.fact210, Shared03.fact209, Shared02.fact154, Shared02.fact144, Shared03.fact437, Shared03.fact208, Shared02.fact160, Shared03.fact463, Shared03.fact169, Shared03.fact441, Shared03.fact446, Shared03.fact170, Shared03.fact465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact12) (dec_false Shared02.fact14) (dec_true Shared03.fact198) (dec_false fact126) (dec_false fact127) (dec_true Shared03.fact224) (dec_true Shared03.fact191) (dec_true Shared03.fact190) (dec_true Shared03.fact175) (dec_true Shared03.fact188) (dec_true Shared03.fact146) (dec_true Shared02.fact50) (dec_true Shared03.fact449) (dec_false Shared02.fact147) (dec_false Shared02.fact37) (dec_false Shared03.fact148) (dec_true Shared03.fact199) (dec_true Shared03.fact219) (dec_false Shared03.fact210) (dec_true Shared03.fact209) (dec_true Shared02.fact154) (dec_true Shared02.fact144) (dec_true Shared03.fact437) (dec_true Shared03.fact208) (dec_false Shared02.fact160) (dec_true Shared03.fact463) (dec_true Shared03.fact169) (dec_true Shared03.fact441) (dec_true Shared03.fact446) (dec_true Shared03.fact170) (dec_true Shared03.fact465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared03.fact153, Shared03.fact217⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact150, fact151, fact152, fact153, fact154, fact157, fact156, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact157) (dec_false fact156) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_true fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact162, fact163⟩, realises199⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨fact165, fact166, fact167, fact168, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact169, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact189, fact190, fact191, fact193, fact192, fact194, fact195, fact196, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact169) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact193) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_true fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨fact198, fact199⟩, realises200⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact202, fact203, fact205, fact206, fact208, fact209, fact211, fact213, fact215, fact217, fact219, fact221, fact207, fact222, fact223, fact224, fact225, fact226, fact231, fact232, fact233, fact234, fact237, fact238, fact239, fact243, fact242, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false fact202) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_true fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_false fact207) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact243) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247)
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
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact304, fact306, fact307, fact308, fact309, fact299, fact310, fact311, fact313, fact314, fact317, fact318, fact319, fact320, fact321, fact303, fact322, fact323, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact286) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact299) (dec_false fact310) (dec_false fact311) (dec_false fact313) (dec_false fact314) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact303) (dec_false fact322) (dec_false fact323) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact325, fact326⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact327, fact328, fact329, fact330, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact331, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact354, fact353, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact331) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact354) (dec_false fact353) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact359, fact360⟩, realises208⟩
-- 0000010000000000110000000000000: sum(sum(product(cantor-set, discrete-naturals), pseudo-arc), sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (¬(PreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (LocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact365, fact366, fact367, fact368, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact369, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact386, fact387, fact389, fact390, fact391, fact393, fact392, fact394, fact395, fact396, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (196640 : Nat).testBit i.val) :=
  Core.mk_realises 196640 (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact369) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact386) (dec_false fact387) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact393) (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196640 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact398, fact399⟩, realises209⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
