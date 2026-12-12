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
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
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
private noncomputable abbrev sp4 := (TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)
private noncomputable abbrev sp5 := (TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)
private noncomputable abbrev sp6 := (ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev sp7 := (Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (OnePoint (ℕ))
private theorem fact0 : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ Shared03.fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact4 : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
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
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared03.fact122 Shared03.fact119 h16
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
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h24 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition11
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact186 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact15 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic83 _ _ _ Shared03.fact95 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact18 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ Shared02.fact198 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact19 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic79 _ _ _ fact18 Shared03.fact107 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact96 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact398 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact400 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact193 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24 : ¬(DiscreteTopology (sp2)) :=
  propLogic81 _ _ _ Shared02.fact183 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact430 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact26 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact28 : ¬(CompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact29 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact30 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact191 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact32 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic189 _ _ _ Shared02.fact185 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h67 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h67
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h66 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h68 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition33
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact198 Shared02.fact369 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact35 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h73 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  have _h74 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition33
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact194 Shared03.fact104 Shared02.fact198 Shared02.fact369 Shared02.fact177 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic135 _ _ _ Shared02.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact39 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ Shared02.fact180 Shared03.fact86 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic83 _ _ _ Shared02.fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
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
  have h80 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact39 fact40 h85
  exact h80
private theorem fact42 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact182 Shared02.fact380 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact184 Shared02.fact381 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact179 Shared02.fact382 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact199 Shared02.fact399 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact176 Shared03.fact81 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact194 Shared03.fact104 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty Circle := by
  have h99 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h99
private theorem fact49 : ¬(PreconnectedSpace (sp7)) :=
  have _h100 : Nonempty Circle := condition48
  have _h101 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact50 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h104 : Nonempty Circle := condition48
  have _h105 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact51 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic83 _ _ _ Shared02.fact186 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact52 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact53 : T1Space (sp7) :=
  propLogic79 _ _ _ Shared02.fact42 Shared02.fact195 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact54 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact55 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact56 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact57 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact60 : ¬(DiscreteTopology (sp7)) :=
  propLogic81 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact61 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact62 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic11 _ _ _ _ Shared02.fact178 Shared02.fact180 Shared02.fact195 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact63 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact64 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic79 _ _ _ Shared02.fact29 fact63 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact65 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact66 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact67 : ¬(CompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared02.fact174 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact68 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared02.fact171 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact69 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact70 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact71 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic105 _ _ _ Shared02.fact185 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nontrivial Circle := by
  have h150 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h150
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h151 : Nontrivial Circle := condition72
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared02.fact198 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h157 : Nontrivial Circle := condition72
  have _h158 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact14 Shared02.fact194 Shared02.fact8 Shared02.fact198 Shared02.fact177 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : SecondCountableTopology (sp7) :=
  propLogic79 _ _ _ Shared02.fact15 Shared02.fact180 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h169 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h164 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact78 fact79 h169
  exact h164
private theorem fact81 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic79 _ _ _ Shared02.fact11 Shared02.fact182 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact82 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared02.fact12 Shared02.fact184 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact83 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared02.fact17 Shared02.fact179 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact84 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared02.fact46 Shared02.fact199 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic79 _ _ _ Shared02.fact6 Shared02.fact176 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic79 _ _ _ Shared02.fact14 Shared02.fact194 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact87 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ Shared02.fact174 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact88 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic124 _ _ _ Shared02.fact178 fact87 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact89 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact92 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ Shared02.fact198 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact93 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact89 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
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
    have h202 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic11 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) Shared02.fact178 Shared02.fact180 Shared02.fact195 h203
    exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition99 : Nonempty (ℕ → Bool) := by
  have h205 : Nonempty (ℕ → Bool) := inferInstance
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nonempty ℕ := by
  have h209 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h209
  have h208 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h209
    exact (inferInstance))
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h210 : Nonempty ℕ := condition100
  let : Nonempty ℕ := h210
  have h207 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h207
private theorem fact102 : ¬(PreconnectedSpace (sp8)) :=
  have _h206 : Nonempty (ℕ → Bool) := condition99
  have _h211 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition101
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact103 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h214 : Nonempty (ℕ → Bool) := condition99
  have _h215 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition101
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact104 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic182 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact105 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact106 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact107 : TopologyByExample.TotallyPathDisconnectedSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact434 Shared01.fact492 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact108 : TotallyDisconnectedSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact250 Shared01.fact489 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact109 : TotallySeparatedSpace (sp8) :=
  propLogic181 _ _ _ Shared00.fact137 Shared01.fact495 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact110 : ZeroDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact260 Shared01.fact464 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact111 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic182 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact112 : ¬(DiscreteTopology (sp8)) :=
  propLogic182 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact113 : TopologyByExample.PunctiformSpace (sp8) :=
  propLogic181 _ _ _ Shared00.fact111 Shared01.fact483 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact114 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic181 _ _ _ Shared03.fact384 Shared01.fact459 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact115 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact116 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact102 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact117 : ¬(CompactSpace (sp8)) :=
  propLogic183 _ _ _ Shared01.fact442 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact118 : LocallyCompactSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact281 Shared01.fact475 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact119 : SigmaCompactSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact296 Shared01.fact488 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact120 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic182 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact121 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic184 _ _ _ Shared01.fact462 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact122 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic240 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact263 Shared01.fact462 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact123 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic161 _ _ _ _ _ _ _ Shared03.fact289 Shared01.fact466 Shared01.fact484 Shared01.fact454 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic211 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact127 : SecondCountableTopology (sp8) :=
  propLogic181 _ _ _ Shared03.fact289 Shared01.fact466 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact128 : T1Space (sp8) :=
  propLogic181 _ _ _ Shared03.fact270 Shared01.fact468 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h268 : (ZeroDimensionalSpace (sp8)) → (SecondCountableTopology (sp8)) → (T1Space (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp8
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp8) := h1
      let : SecondCountableTopology (sp8) := h2
      let : T1Space (sp8) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)
    have h263 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic11 (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) (T1Space (sp8)) (ZeroDimensionalSpace (sp8)) fact110 fact127 fact128 h268
    exact h263
private theorem fact130 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic181 _ _ _ Shared03.fact256 Shared01.fact455 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact131 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact374 Shared01.fact452 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact132 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact380 Shared01.fact457 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact133 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact257 Shared01.fact450 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact134 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact417 Shared01.fact500 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact135 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact245 Shared01.fact448 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact136 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic181 _ _ _ Shared03.fact253 Shared01.fact486 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact137 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic124 _ _ _ Shared01.fact489 Shared01.fact454 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact138 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic5 _ _ Shared02.fact108 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact139 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic132 _ _ _ fact138 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic87 _ _ _ Shared01.fact484 fact139 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact141 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic87 _ _ _ Shared01.fact484 fact139 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact142 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ Shared01.fact445 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact143 : ParacompactSpace ℕ :=
  propLogic4 _ _ Shared03.fact395 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact144 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact142 fact143 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact145 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic241 _ _ _ _ fact144 Shared01.fact484 Shared01.fact442 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact146 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact147 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic12 _ _ _ Shared01.fact455 Shared01.fact442 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact148 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic242 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact453 Shared03.fact389 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact149 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact150 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic218 _ _ _ _ _ _ _ Shared01.fact465 Shared03.fact393 Shared01.fact476 Shared01.fact453 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact152 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic132 _ _ _ Shared02.fact154 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact153 : TotallyDisconnectedSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact250 Shared01.fact477 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact154 : ¬(DiscreteTopology (sp9)) :=
  propLogic59 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact155 : ¬(PreconnectedSpace (sp9)) :=
  propLogic124 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h324 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h323 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic243 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared03.fact371 Shared03.fact357 h324
    exact h323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h325 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint (ℕ)
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h322 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic226 (CompactSpace (OnePoint (ℕ))) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact241 Shared01.fact445 Shared03.fact415 fact156 h325
    exact h322
private theorem fact158 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic244 _ _ _ Shared01.fact48 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact159 : ¬(LocallyPathConnectedSpace (sp9)) :=
  propLogic59 _ _ _ fact158 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) := by
  have h330 : (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp9)) → (LocallyPathConnectedSpace (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp9) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp9))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp9))
  have h321 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) := propLogic37 (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (LocallyPathConnectedSpace (sp9)) (TopologyByExample.PathPreconnectedSpace (sp9)) fact157 fact159 h330
  exact h321
private theorem fact161 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact162 : CompactSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact241 Shared01.fact445 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact163 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ Shared03.fact416 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact164 : NormalSpace (sp9) :=
  propLogic103 _ _ _ fact163 Shared00.fact252 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact165 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic5 _ _ Shared03.fact283 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
private theorem fact166 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact165 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
private theorem fact167 : ¬(TopologyByExample.StronglyConnectedSpace (sp9)) :=
  propLogic64 _ _ _ fact166 («conditional_rule.sum-strongly-connected-summands» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact168 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic245 _ _ _ _ fact162 fact164 fact167 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp9)))
private theorem fact169 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact170 : TopologyByExample.TotallyPathDisconnectedSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact434 Shared01.fact491 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact171 : TotallySeparatedSpace (sp9) :=
  propLogic103 _ _ _ Shared00.fact137 Shared01.fact494 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact172 : ZeroDimensionalSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact260 Shared01.fact463 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact174 : TopologyByExample.PunctiformSpace (sp9) :=
  propLogic103 _ _ _ Shared00.fact111 Shared01.fact481 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact175 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic103 _ _ _ Shared03.fact384 Shared01.fact458 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact176 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact177 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact178 : LocallyCompactSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact281 Shared01.fact474 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact179 : SigmaCompactSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact296 Shared01.fact487 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact180 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact181 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic104 _ _ _ Shared00.fact247 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic201 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact263 Shared00.fact247 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact183 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact184 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic161 _ _ _ _ _ _ _ Shared03.fact289 Shared01.fact465 Shared01.fact476 Shared01.fact453 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact185 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact187 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic103 _ _ _ Shared03.fact256 Shared01.fact443 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact188 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact374 Shared01.fact451 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact189 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact380 Shared01.fact456 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact190 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact257 Shared01.fact449 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact191 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact417 Shared01.fact499 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact245 Shared01.fact447 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact193 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic103 _ _ _ Shared03.fact253 Shared01.fact485 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact194 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic124 _ _ _ Shared01.fact477 Shared01.fact453 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact195 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic5 _ _ Shared01.fact453 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact196 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic117 _ _ _ Shared01.fact491 fact195 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact197 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic246 _ _ _ _ Shared01.fact445 Shared00.fact259 fact195 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact198 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact199 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact201 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic50 _ _ _ Shared01.fact476 Shared01.fact453 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact202 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact203 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic247 _ _ _ Shared01.fact490 Shared01.fact453 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact204 : TopologyByExample.AlmostDiscreteSpace (OnePoint (ℕ)) :=
  propLogic248 _ _ _ Shared03.fact357 Shared03.fact358 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact205 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint (ℕ)) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint (ℕ))))
private theorem fact206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic87 _ _ _ fact205 fact195 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact207 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ Shared03.fact364 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact208 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic150 _ _ _ Shared00.fact98 Shared00.fact216 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic117 _ _ _ Shared03.fact398 fact208 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact210 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared03.fact434 Shared02.fact167 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact211 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared00.fact137 Shared03.fact412 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact213 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared00.fact111 Shared02.fact150 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h438 : Nonempty (ℕ → Bool) := condition99
  have _h439 : Nonempty ℕ := condition100
  propLogic151 _ _ _ Shared03.fact284 Shared03.fact400 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact215 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact217 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact218 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h448 : Nonempty (ℕ → Bool) := condition99
  have _h449 : Nonempty ℕ := condition100
  propLogic59 _ _ _ Shared00.fact74 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact219 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h452 : Nonempty (ℕ → Bool) := condition99
  have _h453 : Nonempty ℕ := condition100
  propLogic59 _ _ _ Shared00.fact106 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic150 _ _ _ Shared00.fact125 Shared02.fact107 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact221 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact222 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ Shared00.fact137 Shared03.fact412 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact223 : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ Shared00.fact111 Shared02.fact150 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact224 : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic59 _ _ _ Shared00.fact77 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact225 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact226 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ Shared03.fact274 Shared00.fact217 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact227 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ Shared00.fact66 Shared00.fact204 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact228 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogic56 _ _ _ Shared00.fact61 Shared03.fact388 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic6 _ _ Shared02.fact108 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact230 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic241 _ _ _ _ fact143 Shared03.fact387 Shared03.fact359 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition231 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h478 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h478
private theorem fact232 : ¬(PreconnectedSpace (sp1)) :=
  have _h479 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition231
  have _h480 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact233 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h483 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition231
  have _h484 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact234 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact310 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact235 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact236 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact235 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact237 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic103 _ _ _ Shared03.fact318 fact18 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact238 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact336 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact239 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact352 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact241 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact343 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact242 : ¬(DiscreteTopology (sp1)) :=
  propLogic59 _ _ _ Shared03.fact311 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact243 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact337 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact244 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic103 _ _ _ Shared03.fact335 fact63 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact245 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact246 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact247 : ¬(CompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared02.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact248 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared02.fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact249 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact250 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic59 _ _ _ Shared03.fact329 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact251 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic104 _ _ _ Shared02.fact185 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h523 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h523
private theorem fact253 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h524 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition252
  have _h525 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact317 Shared02.fact198 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact254 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h530 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition252
  have _h531 : Nonempty TopologyByExample.DiscreteRationalExtension := condition10
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact346 Shared02.fact194 Shared03.fact317 Shared02.fact198 Shared01.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact256 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact257 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact258 : SecondCountableTopology (sp1) :=
  propLogic103 _ _ _ Shared03.fact332 Shared02.fact180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact259 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic59 _ _ _ Shared03.fact313 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h542 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h537 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact258 fact259 h542
  exact h537
private theorem fact261 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic103 _ _ _ Shared01.fact18 Shared02.fact182 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact262 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic103 _ _ _ Shared01.fact19 Shared02.fact184 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact263 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic103 _ _ _ Shared01.fact20 Shared02.fact179 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact264 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic103 _ _ _ Shared01.fact36 Shared02.fact199 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic103 _ _ _ Shared03.fact306 Shared02.fact176 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact266 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic103 _ _ _ Shared03.fact346 Shared02.fact194 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty TopologyByExample.DisjointCubes := by
  have h557 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h557
private theorem fact268 : ¬(PreconnectedSpace (sp3)) :=
  have _h556 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition231
  have _h558 : Nonempty TopologyByExample.DisjointCubes := condition267
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h561 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition231
  have _h562 : Nonempty TopologyByExample.DisjointCubes := condition267
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact270 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact310 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact271 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact272 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic69 _ _ _ Shared03.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact273 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact275 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact336 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact276 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact352 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact278 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact343 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact279 : ¬(DiscreteTopology (sp3)) :=
  propLogic59 _ _ _ Shared03.fact311 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact280 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact337 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact281 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact282 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact283 : ¬(CompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact284 : LocallyCompactSpace (sp3) :=
  propLogic103 _ _ _ Shared03.fact325 Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact285 : SigmaCompactSpace (sp3) :=
  propLogic103 _ _ _ Shared03.fact348 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact286 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact329 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact287 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic72 _ _ _ Shared03.fact322 Shared03.fact121 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact288 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h601 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition231
  have _h602 : Nonempty TopologyByExample.DisjointCubes := condition267
  propLogic151 _ _ _ Shared03.fact310 Shared03.fact125 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact289 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact290 : SecondCountableTopology (sp3) :=
  propLogic103 _ _ _ Shared03.fact332 Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact291 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact292 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic117 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact131 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact295 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic59 _ _ _ Shared03.fact313 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h619 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h616 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact290 fact295 h619
  exact h616
private theorem fact297 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact117 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact298 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact116 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact299 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic103 _ _ _ Shared01.fact20 Shared03.fact115 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact300 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic103 _ _ _ Shared01.fact36 Shared03.fact140 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic103 _ _ _ Shared03.fact306 Shared03.fact110 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact302 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic103 _ _ _ Shared03.fact346 Shared03.fact136 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h635 : Nonempty (ℕ → Bool) := condition99
  let : Nonempty (ℕ → Bool) := h635
  have h636 : Nonempty ℕ := condition100
  let : Nonempty ℕ := h636
  have h634 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition304 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h637 : Nonempty ((ℕ → Bool) × (ℕ)) := condition303
  let : Nonempty ((ℕ → Bool) × (ℕ)) := h637
  have h633 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
  have h640 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition231
  let : Nonempty TopologyByExample.SineInsertionConstruction.Space := h640
  have h639 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h639
private theorem fact306 : ¬(PreconnectedSpace (sp0)) :=
  have _h638 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition304
  have _h641 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition305
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact307 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h644 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition304
  have _h645 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition305
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact308 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact327 («conditional_rule.sum-locally-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact309 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic83 _ _ _ Shared03.fact316 («conditional_rule.sum-has-countable-dispersion-set» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact311 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact310 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact312 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic79 _ _ _ Shared00.fact617 Shared03.fact351 («conditional_rule.sum-totally-path-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact313 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact350 («conditional_rule.sum-totally-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact314 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact353 («conditional_rule.sum-totally-separated» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact356 («conditional_rule.sum-zero-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact344 («conditional_rule.sum-scattered» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact317 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ Shared03.fact312 («conditional_rule.sum-discrete» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact318 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact341 («conditional_rule.sum-punctiform» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact319 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact307 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact320 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact306 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact321 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared00.fact589 («conditional_rule.sum-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact322 : LocallyCompactSpace (sp0) :=
  propLogic79 _ _ _ Shared00.fact605 Shared03.fact326 («conditional_rule.sum-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact323 : SigmaCompactSpace (sp0) :=
  propLogic79 _ _ _ Shared00.fact614 Shared03.fact349 («conditional_rule.sum-sigma-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact324 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact330 («conditional_rule.sum-nowhere-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact325 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic82 _ _ _ Shared00.fact601 Shared03.fact323 («conditional_rule.sum-has-isolated-point-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact326 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact340 («conditional_rule.sum-open-orbits» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact327 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp0)))
private theorem fact328 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact327 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact329 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ Shared00.fact608 Shared03.fact345 («conditional_rule.sum-second-countable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact330 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic117 _ _ _ fact329 fact326 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact328 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact332 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic132 _ _ _ Shared03.fact342 («conditional_rule.sum-not-rigid-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact333 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic83 _ _ _ Shared03.fact314 («conditional_rule.sum-embeddable-in-real-line» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h700 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h697 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact329 fact333 h700
  exact h697
private theorem fact335 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact309 («conditional_rule.sum-dim-at-most-one» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact336 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact315 («conditional_rule.sum-finite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact337 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact308 («conditional_rule.sum-countable-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact338 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact354 («conditional_rule.sum-weakly-infinite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ Shared00.fact595 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact340 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ Shared00.fact611 Shared03.fact347 («conditional_rule.sum-separable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition341 : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h714 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition342 : Nonempty (OnePoint ℕ) := by
  have h718 : Nonempty (OnePoint ℕ) := inferInstance
  exact h718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition343 : Nonempty (ℕ × OnePoint ℕ) := by
  have h717 : Nonempty ℕ := condition100
  let : Nonempty ℕ := h717
  have h719 : Nonempty (OnePoint ℕ) := condition342
  let : Nonempty (OnePoint ℕ) := h719
  have h716 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h716
private theorem fact344 : ¬(PreconnectedSpace (sp5)) :=
  have _h715 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h720 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact345 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h723 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h724 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact346 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact82 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact347 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact348 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact347 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact349 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact88 Shared02.fact169 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact350 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact87 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact351 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact89 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact353 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact86 («conditional_rule.sum-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact354 : ¬(DiscreteTopology (sp5)) :=
  propLogic81 _ _ _ Shared02.fact75 («conditional_rule.sum-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact355 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact83 Shared02.fact152 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact356 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic79 _ _ _ Shared02.fact55 Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact357 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact358 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact359 : ¬(CompactSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact360 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact81 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact361 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact362 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact149 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact363 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic105 _ _ _ Shared02.fact137 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact364 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h763 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h764 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic190 _ _ _ _ _ Shared02.fact87 Shared02.fact164 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact365 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact364 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact366 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic212 _ _ _ _ _ _ _ Shared02.fact72 Shared02.fact159 Shared02.fact156 Shared02.fact116 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact367 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic135 _ _ _ Shared02.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact369 : SecondCountableTopology (sp5) :=
  propLogic79 _ _ _ Shared02.fact72 Shared02.fact159 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact370 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic81 _ _ _ Shared02.fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h779 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h774 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact369 fact370 h779
  exact h774
private theorem fact372 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact373 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact56 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact374 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact70 Shared02.fact114 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact375 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact90 Shared02.fact170 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact376 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact50 Shared02.fact106 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact377 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact71 Shared02.fact162 («conditional_rule.sum-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition378 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h794 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h794
private theorem fact379 : ¬(PreconnectedSpace (sp6)) :=
  have _h793 : Nonempty (ℕ × OnePoint ℕ) := condition343
  have _h795 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition378
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact380 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h798 : Nonempty (ℕ × OnePoint ℕ) := condition343
  have _h799 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition378
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact381 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact382 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact379 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact383 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact382 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact384 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact169 Shared01.fact129 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact385 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact128 («conditional_rule.sum-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact386 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact130 («conditional_rule.sum-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact125 («conditional_rule.sum-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact388 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact126 («conditional_rule.sum-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact389 : ¬(DiscreteTopology (sp6)) :=
  propLogic59 _ _ _ Shared02.fact116 («conditional_rule.sum-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact390 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact152 Shared01.fact122 («conditional_rule.sum-punctiform» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact391 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic103 _ _ _ Shared02.fact131 Shared01.fact117 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact392 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact393 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact394 : ¬(CompactSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact97 («conditional_rule.sum-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact395 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact120 («conditional_rule.sum-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact396 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact127 («conditional_rule.sum-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact397 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact149 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact398 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic68 _ _ _ Shared02.fact137 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact399 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h838 : Nonempty (ℕ × OnePoint ℕ) := condition343
  have _h839 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition378
  propLogic204 _ _ _ _ _ Shared02.fact164 Shared01.fact128 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact400 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact399 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact401 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic205 _ _ _ _ _ _ _ Shared02.fact159 Shared01.fact106 Shared02.fact156 Shared02.fact116 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact402 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact403 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact404 : SecondCountableTopology (sp6) :=
  propLogic103 _ _ _ Shared02.fact159 Shared01.fact106 («conditional_rule.sum-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact405 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic69 _ _ _ Shared01.fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h854 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h849 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact404 fact405 h854
  exact h849
private theorem fact407 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic69 _ _ _ Shared01.fact98 («conditional_rule.sum-dim-at-most-one» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact408 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact121 Shared01.fact111 («conditional_rule.sum-finite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact409 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact114 Shared01.fact113 («conditional_rule.sum-countable-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact410 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact170 Shared01.fact131 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact411 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact106 Shared01.fact88 («conditional_rule.sum-completely-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact412 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic103 _ _ _ Shared02.fact162 Shared01.fact105 («conditional_rule.sum-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact413 : ¬(PreconnectedSpace (sp4)) :=
  have _h868 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h869 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic83 _ _ _ Shared02.fact109 («conditional_rule.product-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact414 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h872 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h873 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact68 («conditional_rule.product-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact415 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h876 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h877 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact82 («conditional_rule.product-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact416 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic134 _ _ _ Shared02.fact77 Shared02.fact163 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact417 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact418 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic9 _ _ _ Shared02.fact88 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact419 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h886 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h887 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact87 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact420 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h890 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h891 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact89 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h894 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h895 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact91 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact422 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h898 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h899 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact86 («conditional_rule.product-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact423 : ¬(DiscreteTopology (sp4)) :=
  have _h902 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic52 _ _ Shared02.fact75 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact424 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic9 _ _ _ Shared02.fact83 Shared02.fact152 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact425 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  have _h907 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h908 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic155 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact55 Shared02.fact111 Shared02.fact164 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact426 : ¬(ContractibleSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact69 («conditional_rule.product-contractible» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact427 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic132 _ _ _ Shared02.fact123 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact428 : ¬(CompactSpace (sp4)) :=
  have _h915 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h916 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact59 («conditional_rule.product-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact429 : ¬(LocallyCompactSpace (sp4)) :=
  have _h919 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h920 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic135 _ _ _ Shared02.fact81 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact430 : ¬(SigmaCompactSpace (sp4)) :=
  have _h923 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h924 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact431 : TopologyByExample.NowhereLocallyCompactSpace (sp4) :=
  propLogic189 _ _ _ Shared02.fact84 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact432 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic81 _ _ _ Shared02.fact78 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact433 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h931 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h932 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic156 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact63 Shared02.fact79 Shared02.fact164 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact434 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact433 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact435 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h937 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h938 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact63 Shared02.fact72 Shared02.fact79 Shared02.fact164 Shared02.fact162 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact436 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact434 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact437 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h943 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h944 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic135 _ _ _ Shared02.fact85 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact438 : SecondCountableTopology (sp4) :=
  propLogic9 _ _ _ Shared02.fact72 Shared02.fact159 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact439 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h950 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h951 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic135 _ _ _ Shared02.fact73 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h953 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h946 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact438 fact439 h953
  exact h946
private theorem fact441 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h955 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h956 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic135 _ _ _ Shared02.fact57 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact442 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h959 : Nonempty TopologyByExample.CountableErdosStar.Space := condition341
  have _h960 : Nonempty (ℕ × OnePoint ℕ) := condition343
  propLogic135 _ _ _ Shared02.fact56 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact443 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic9 _ _ _ Shared02.fact70 Shared02.fact114 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact444 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ Shared03.fact395 Shared02.fact102 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact445 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic9 _ _ _ Shared02.fact51 fact444 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact446 : PerfectlyNormalSpace (sp4) :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp4)))
private theorem fact447 : CompletelyNormalSpace (sp4) :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic19 _ _ _ _ fact438 fact447 fact443 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact449 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic9 _ _ _ Shared02.fact50 Shared02.fact106 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact450 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic9 _ _ _ Shared02.fact71 Shared02.fact162 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact0, fact1, Shared03.fact125, fact2, fact3, Shared03.fact138, Shared03.fact134, Shared03.fact139, Shared03.fact141, Shared03.fact135, Shared03.fact118, Shared03.fact130, Shared03.fact120, fact4, fact5, Shared03.fact109, Shared03.fact124, Shared03.fact137, Shared03.fact129, Shared03.fact121, fact6, fact7, Shared03.fact114, fact8, Shared03.fact131, fact9, Shared03.fact119, Shared03.fact117, Shared03.fact116, Shared03.fact115, Shared03.fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact0) (dec_false fact1) (dec_true Shared03.fact125) (dec_false fact2) (dec_false fact3) (dec_false Shared03.fact138) (dec_false Shared03.fact134) (dec_false Shared03.fact139) (dec_false Shared03.fact141) (dec_false Shared03.fact135) (dec_false Shared03.fact118) (dec_false Shared03.fact130) (dec_false Shared03.fact120) (dec_false fact4) (dec_false fact5) (dec_false Shared03.fact109) (dec_true Shared03.fact124) (dec_true Shared03.fact137) (dec_false Shared03.fact129) (dec_false Shared03.fact121) (dec_false fact6) (dec_false fact7) (dec_false Shared03.fact114) (dec_false fact8) (dec_false Shared03.fact131) (dec_false fact9) (dec_false Shared03.fact119) (dec_false Shared03.fact117) (dec_false Shared03.fact116) (dec_true Shared03.fact115) (dec_true Shared03.fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared03.fact110, Shared03.fact136⟩, realises61⟩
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
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact88, fact89, Shared02.fact186, fact90, fact91, fact18, Shared02.fact198, Shared02.fact197, Shared02.fact178, Shared02.fact193, Shared02.fact183, fact92, fact63, fact93, fact94, Shared02.fact174, Shared02.fact171, Shared02.fact173, Shared02.fact191, Shared02.fact185, fact95, fact96, Shared02.fact177, fact97, Shared02.fact192, fact98, fact62, Shared02.fact182, Shared02.fact184, Shared02.fact179, Shared02.fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact88) (dec_false fact89) (dec_false Shared02.fact186) (dec_false fact90) (dec_false fact91) (dec_true fact18) (dec_true Shared02.fact198) (dec_true Shared02.fact197) (dec_true Shared02.fact178) (dec_false Shared02.fact193) (dec_false Shared02.fact183) (dec_true fact92) (dec_true fact63) (dec_false fact93) (dec_false fact94) (dec_false Shared02.fact174) (dec_false Shared02.fact171) (dec_false Shared02.fact173) (dec_false Shared02.fact191) (dec_true Shared02.fact185) (dec_false fact95) (dec_false fact96) (dec_false Shared02.fact177) (dec_false fact97) (dec_false Shared02.fact192) (dec_true fact98) (dec_true fact62) (dec_true Shared02.fact182) (dec_true Shared02.fact184) (dec_true Shared02.fact179) (dec_true Shared02.fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨Shared02.fact176, Shared02.fact194⟩, realises166⟩
-- 0000011110011000110100000111111: sum(cantor-set, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact129, fact130, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  Core.mk_realises 2114656736 (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_true fact133) (dec_true fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact135, fact136⟩, realises170⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact137, fact140, Shared01.fact479, fact141, fact145, Shared01.fact492, Shared01.fact489, Shared01.fact495, Shared01.fact464, Shared01.fact484, Shared01.fact454, Shared01.fact483, Shared01.fact459, fact146, fact147, Shared01.fact442, Shared01.fact475, Shared01.fact488, Shared01.fact480, Shared01.fact462, fact148, fact149, fact150, fact151, fact152, Shared01.fact469, Shared01.fact455, Shared01.fact452, Shared01.fact457, Shared01.fact450, Shared01.fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact137) (dec_false fact140) (dec_false Shared01.fact479) (dec_false fact141) (dec_false fact145) (dec_true Shared01.fact492) (dec_true Shared01.fact489) (dec_true Shared01.fact495) (dec_true Shared01.fact464) (dec_true Shared01.fact484) (dec_false Shared01.fact454) (dec_true Shared01.fact483) (dec_true Shared01.fact459) (dec_false fact146) (dec_false fact147) (dec_false Shared01.fact442) (dec_true Shared01.fact475) (dec_true Shared01.fact488) (dec_false Shared01.fact480) (dec_true Shared01.fact462) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true Shared01.fact469) (dec_true Shared01.fact455) (dec_true Shared01.fact452) (dec_true Shared01.fact457) (dec_true Shared01.fact450) (dec_true Shared01.fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared01.fact448, Shared01.fact486⟩, realises171⟩
-- 0000011110011001110100000111111: sum(cantor-set, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) := ⟨fact155, fact160, fact161, fact168, fact169, fact170, fact153, fact171, fact172, fact173, fact154, fact174, fact175, fact176, fact177, fact162, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact157, fact187, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  Core.mk_realises 2114689504 (dec_false fact155) (dec_false fact160) (dec_false fact161) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_true fact153) (dec_true fact171) (dec_true fact172) (dec_false fact173) (dec_false fact154) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_true fact162) (dec_true fact178) (dec_true fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact157) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (ℕ))), inferInstance, ⟨fact192, fact193⟩, realises174⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact194, fact196, Shared01.fact478, fact197, fact198, Shared01.fact491, Shared01.fact477, Shared01.fact494, Shared01.fact463, Shared01.fact476, Shared01.fact453, Shared01.fact481, Shared01.fact458, fact199, fact200, Shared01.fact445, Shared01.fact474, Shared01.fact487, Shared00.fact246, Shared00.fact247, fact201, fact202, fact203, fact206, Shared00.fact254, fact156, Shared01.fact443, Shared01.fact451, Shared01.fact456, Shared01.fact449, Shared01.fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact194) (dec_false fact196) (dec_false Shared01.fact478) (dec_false fact197) (dec_false fact198) (dec_true Shared01.fact491) (dec_true Shared01.fact477) (dec_true Shared01.fact494) (dec_true Shared01.fact463) (dec_true Shared01.fact476) (dec_false Shared01.fact453) (dec_true Shared01.fact481) (dec_true Shared01.fact458) (dec_false fact199) (dec_false fact200) (dec_true Shared01.fact445) (dec_true Shared01.fact474) (dec_true Shared01.fact487) (dec_false Shared00.fact246) (dec_true Shared00.fact247) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact206) (dec_false Shared00.fact254) (dec_true fact156) (dec_true Shared01.fact443) (dec_true Shared01.fact451) (dec_true Shared01.fact456) (dec_true Shared01.fact449) (dec_true Shared01.fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared01.fact447, Shared01.fact485⟩, realises175⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨Shared03.fact364, Shared03.fact365, Shared03.fact403, fact207, fact209, fact210, Shared03.fact414, fact211, Shared03.fact392, fact212, Shared03.fact378, fact213, Shared03.fact386, Shared03.fact366, Shared03.fact383, Shared03.fact360, Shared03.fact402, Shared03.fact410, Shared03.fact406, Shared03.fact390, fact214, fact215, Shared03.fact370, fact216, fact217, Shared03.fact399, Shared03.fact379, Shared03.fact377, Shared03.fact382, Shared03.fact373, Shared03.fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false Shared03.fact364) (dec_false Shared03.fact365) (dec_false Shared03.fact403) (dec_false fact207) (dec_false fact209) (dec_true fact210) (dec_true Shared03.fact414) (dec_true fact211) (dec_true Shared03.fact392) (dec_false fact212) (dec_false Shared03.fact378) (dec_true fact213) (dec_true Shared03.fact386) (dec_false Shared03.fact366) (dec_false Shared03.fact383) (dec_false Shared03.fact360) (dec_true Shared03.fact402) (dec_true Shared03.fact410) (dec_false Shared03.fact406) (dec_true Shared03.fact390) (dec_false fact214) (dec_false fact215) (dec_true Shared03.fact370) (dec_false fact216) (dec_false fact217) (dec_true Shared03.fact399) (dec_true Shared03.fact379) (dec_true Shared03.fact377) (dec_true Shared03.fact382) (dec_true Shared03.fact373) (dec_true Shared03.fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨Shared03.fact362, Shared03.fact408⟩, realises180⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨fact218, fact219, Shared01.fact351, fact220, fact221, Shared01.fact371, Shared01.fact366, fact222, Shared01.fact326, Shared01.fact359, Shared01.fact329, fact223, Shared01.fact341, fact224, fact225, Shared01.fact308, Shared01.fact349, Shared01.fact364, Shared01.fact355, Shared01.fact344, fact226, fact227, Shared01.fact317, fact228, Shared01.fact357, Shared01.fact345, Shared01.fact335, Shared01.fact327, Shared01.fact336, Shared01.fact320, Shared01.fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false fact218) (dec_false fact219) (dec_false Shared01.fact351) (dec_false fact220) (dec_false fact221) (dec_true Shared01.fact371) (dec_true Shared01.fact366) (dec_true fact222) (dec_true Shared01.fact326) (dec_false Shared01.fact359) (dec_false Shared01.fact329) (dec_true fact223) (dec_true Shared01.fact341) (dec_false fact224) (dec_false fact225) (dec_false Shared01.fact308) (dec_true Shared01.fact349) (dec_true Shared01.fact364) (dec_false Shared01.fact355) (dec_false Shared01.fact344) (dec_true fact226) (dec_true fact227) (dec_true Shared01.fact317) (dec_true fact228) (dec_false Shared01.fact357) (dec_true Shared01.fact345) (dec_true Shared01.fact335) (dec_true Shared01.fact327) (dec_true Shared01.fact336) (dec_true Shared01.fact320) (dec_true Shared01.fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨Shared01.fact311, Shared01.fact361⟩, realises183⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact108, Shared00.fact14, Shared03.fact400, fact229, fact230, Shared02.fact167, Shared03.fact413, Shared03.fact412, Shared03.fact391, Shared03.fact387, Shared03.fact357, Shared02.fact150, Shared03.fact385, Shared00.fact15, Shared02.fact122, Shared03.fact359, Shared03.fact401, Shared03.fact409, Shared02.fact148, Shared03.fact389, Shared00.fact217, Shared00.fact204, Shared03.fact369, Shared03.fact388, Shared02.fact154, Shared00.fact220, Shared03.fact375, Shared03.fact376, Shared03.fact381, Shared03.fact372, Shared03.fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact108) (dec_false Shared00.fact14) (dec_true Shared03.fact400) (dec_false fact229) (dec_false fact230) (dec_true Shared02.fact167) (dec_true Shared03.fact413) (dec_true Shared03.fact412) (dec_true Shared03.fact391) (dec_true Shared03.fact387) (dec_true Shared03.fact357) (dec_true Shared02.fact150) (dec_true Shared03.fact385) (dec_false Shared00.fact15) (dec_false Shared02.fact122) (dec_false Shared03.fact359) (dec_true Shared03.fact401) (dec_true Shared03.fact409) (dec_false Shared02.fact148) (dec_true Shared03.fact389) (dec_true Shared00.fact217) (dec_true Shared00.fact204) (dec_true Shared03.fact369) (dec_true Shared03.fact388) (dec_false Shared02.fact154) (dec_true Shared00.fact220) (dec_true Shared03.fact375) (dec_true Shared03.fact376) (dec_true Shared03.fact381) (dec_true Shared03.fact372) (dec_true Shared03.fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared03.fact361, Shared03.fact407⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact253, fact254, fact255, fact256, fact257, fact260, fact259, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact260) (dec_false fact259) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact265, fact266⟩, realises199⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨fact268, fact269, fact270, fact271, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact272, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact292, fact293, fact294, fact296, fact295, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact272) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact296) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨fact301, fact302⟩, realises200⟩
-- 0000010000000000110000000000000: sum(sum(product(cantor-set, discrete-naturals), pseudo-arc), sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (¬(PreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (LocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact306, fact307, fact308, fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact310, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact327, fact328, fact330, fact331, fact332, fact334, fact333, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (196640 : Nat).testBit i.val) :=
  Core.mk_realises 196640 (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact310) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact334) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196640 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact339, fact340⟩, realises209⟩
-- 0000010000011000000100000000011: sum(countable-dimensional-erdos-star, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) := ⟨fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact371, fact370, fact372, fact373, fact374, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)) = (fun i ↦ (1611143200 : Nat).testBit i.val) :=
  Core.mk_realises 1611143200 (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact371) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611143200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)), inferInstance, ⟨fact376, fact377⟩, realises254⟩
-- 0000010000011000000100000000111: sum(discrete-naturals-times-opc-discrete-naturals, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact406, fact405, fact407, fact408, fact409, fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879578656 : Nat).testBit i.val) :=
  Core.mk_realises 1879578656 (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact406) (dec_false fact405) (dec_false fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879578656 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact411, fact412⟩, realises255⟩
-- 0000010000011000001000000000011: product(countable-dimensional-erdos-star, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) := ⟨fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact440, fact439, fact441, fact442, fact443, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)) = (fun i ↦ (1610881056 : Nat).testBit i.val) :=
  Core.mk_realises 1610881056 (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact440) (dec_false fact439) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_true fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610881056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)), inferInstance, ⟨fact449, fact450⟩, realises256⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
