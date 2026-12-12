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
private noncomputable abbrev sp9 := (TopologyByExample.DisjointCubes) ⊕ (Bool)
private theorem fact0 : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic8 _ _ Shared03.fact155 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact4 : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_homogeneousSpace
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem fact8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DisjointCubes)))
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
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared03.fact157 Shared03.fact154 h16
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.DisjointCubes := by
  have h18 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nonempty Bool := by
  have h21 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h21
  have h20 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h21
    exact (inferInstance))
  exact h20
private theorem fact12 : ¬(PreconnectedSpace (sp9)) :=
  have _h19 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h22 : Nonempty Bool := condition11
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h25 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h26 : Nonempty Bool := condition11
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact14 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact15 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic78 _ _ _ Shared03.fact155 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact16 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic8 _ _ fact15 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact17 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact18 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact171 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact175 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact177 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact172 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact22 : ¬(DiscreteTopology (sp9)) :=
  propLogic78 _ _ _ Shared03.fact153 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact23 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact168 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact24 : ¬(ContractibleSpace (sp9)) :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact25 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact26 : ¬(CompactSpace (sp9)) :=
  propLogic78 _ _ _ Shared03.fact145 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h55 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h56 : Nonempty Bool := condition11
  propLogic173 _ _ _ _ _ Shared03.fact171 Shared03.fact50 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic110 _ _ _ Shared03.fact169 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact31 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic78 _ _ _ Shared03.fact154 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h67 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h64 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) Shared02.fact509 fact31 h67
  exact h64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.DiscreteRationalExtension := by
  have h69 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  exact h69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h71 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h71
private theorem fact35 : ¬(PreconnectedSpace (sp2)) :=
  have _h70 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h72 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition34
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h75 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h76 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition34
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact129 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic68 _ _ _ Shared03.fact241 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact41 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ Shared03.fact141 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact42 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic66 _ _ _ fact41 Shared03.fact248 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact251 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact136 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : ¬(DiscreteTopology (sp2)) :=
  propLogic69 _ _ _ Shared03.fact126 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact48 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact252 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact49 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact51 : ¬(CompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact53 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact116 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact134 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact55 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic171 _ _ _ Shared03.fact128 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h118 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h118
private theorem fact57 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h117 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h119 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition56
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact141 Shared03.fact229 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact58 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h124 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h125 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition56
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact137 Shared03.fact231 Shared03.fact141 Shared03.fact229 Shared03.fact120 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic123 _ _ _ Shared03.fact135 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact62 : SecondCountableTopology (sp2) :=
  propLogic66 _ _ _ Shared03.fact123 Shared03.fact230 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h136 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h131 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact62 fact63 h136
  exact h131
private theorem fact65 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact125 Shared03.fact235 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact66 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact127 Shared03.fact236 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact122 Shared03.fact237 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact68 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact142 Shared03.fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact119 Shared03.fact228 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact137 Shared03.fact231 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty Circle := by
  have h150 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h150
private theorem fact72 : ¬(PreconnectedSpace (sp8)) :=
  have _h151 : Nonempty Circle := condition71
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h155 : Nonempty Circle := condition71
  have _h156 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact129 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact75 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact76 : T1Space (sp8) :=
  propLogic66 _ _ _ Shared01.fact43 Shared03.fact138 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact45 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic6 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact79 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact44 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact80 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact46 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact48 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact82 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact41 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact83 : ¬(DiscreteTopology (sp8)) :=
  propLogic69 _ _ _ Shared01.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact84 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact85 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic92 _ _ _ _ Shared03.fact121 Shared03.fact123 Shared03.fact138 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact86 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact87 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic66 _ _ _ Shared01.fact29 fact86 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact88 : ¬(ContractibleSpace (sp8)) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact89 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic8 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact90 : ¬(CompactSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact91 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact92 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact116 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact94 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic120 _ _ _ Shared03.fact128 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nontrivial Circle := by
  have h201 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h201
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h202 : Nontrivial Circle := condition95
  have _h203 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact11 Shared03.fact141 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h208 : Nontrivial Circle := condition95
  have _h209 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact17 Shared03.fact137 Shared01.fact11 Shared03.fact141 Shared03.fact120 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic7 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic123 _ _ _ Shared01.fact40 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact101 : SecondCountableTopology (sp8) :=
  propLogic66 _ _ _ Shared01.fact18 Shared03.fact123 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact102 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic69 _ _ _ Shared01.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h220 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h215 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact101 fact102 h220
  exact h215
private theorem fact104 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact14 Shared03.fact125 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact105 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact15 Shared03.fact127 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact106 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact19 Shared03.fact122 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact47 Shared03.fact142 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact9 Shared03.fact119 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact109 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic66 _ _ _ Shared01.fact17 Shared03.fact137 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact110 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic8 _ _ Shared03.fact117 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact111 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic98 _ _ _ Shared03.fact121 fact110 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic8 _ _ fact111 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact113 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact115 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ Shared03.fact141 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact116 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact117 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic8 _ _ fact111 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact119 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h254 : (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) → (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) → (T1Space TopologyByExample.DiscreteRationalExtension) → (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DiscreteRationalExtension
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := h1
      let : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := h2
      let : T1Space TopologyByExample.DiscreteRationalExtension := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder)
    have h253 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic92 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) Shared03.fact121 Shared03.fact123 Shared03.fact138 h254
    exact h253
private theorem fact122 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic98 _ _ _ Shared03.fact340 Shared03.fact292 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact123 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic8 _ _ Shared02.fact49 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact124 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic88 _ _ _ fact123 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared03.fact333 fact124 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact126 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared03.fact333 fact124 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact127 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ Shared03.fact279 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact128 : ParacompactSpace ℕ :=
  propLogic1 _ _ Shared03.fact270 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact129 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact127 fact128 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic37 _ _ _ _ fact129 Shared03.fact333 Shared03.fact269 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact131 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact132 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic15 _ _ _ Shared03.fact293 Shared03.fact269 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact133 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact291 Shared03.fact302 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact134 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact135 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic211 _ _ _ _ _ _ _ Shared03.fact277 Shared03.fact307 Shared03.fact321 Shared03.fact291 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact136 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ fact134 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact137 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic88 _ _ _ Shared00.fact73 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact138 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic98 _ _ _ Shared03.fact322 Shared03.fact291 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact139 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic8 _ _ Shared03.fact291 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic117 _ _ _ Shared03.fact342 fact139 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact141 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic223 _ _ _ _ Shared03.fact279 Shared03.fact274 fact139 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact142 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic8 _ _ fact141 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact143 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact144 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic8 _ _ fact138 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ Shared03.fact321 Shared03.fact291 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic224 _ _ _ Shared03.fact341 Shared03.fact291 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (OnePoint (ℕ))))
private theorem fact149 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic7 _ _ Shared02.fact49 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact150 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic37 _ _ _ _ fact128 Shared03.fact300 Shared03.fact268 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h314 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h314
private theorem fact152 : ¬(PreconnectedSpace (sp1)) :=
  have _h315 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h316 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact153 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h319 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h320 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact154 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact155 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact156 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact155 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact157 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact15 fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact158 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact159 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact34 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact160 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact36 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact33 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact162 : ¬(DiscreteTopology (sp1)) :=
  propLogic78 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact163 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact164 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic89 _ _ _ Shared02.fact17 fact86 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact165 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact166 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact152 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact167 : ¬(CompactSpace (sp1)) :=
  propLogic76 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact168 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic76 _ _ _ Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact169 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic76 _ _ _ Shared03.fact116 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact170 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact171 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic91 _ _ _ Shared03.fact128 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition172 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h359 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h359
private theorem fact173 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h360 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition172
  have _h361 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared03.fact141 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact174 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact173 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact175 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h366 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition172
  have _h367 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact10 Shared03.fact137 Shared02.fact8 Shared03.fact141 Shared02.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact177 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic111 _ _ _ Shared03.fact135 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact178 : SecondCountableTopology (sp1) :=
  propLogic89 _ _ _ Shared02.fact9 Shared03.fact123 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact179 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic78 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h378 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h373 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact178 fact179 h378
  exact h373
private theorem fact181 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact18 Shared03.fact125 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact182 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact19 Shared03.fact127 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact183 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact20 Shared03.fact122 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact184 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact35 Shared03.fact142 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact185 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact7 Shared03.fact119 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact186 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic89 _ _ _ Shared02.fact10 Shared03.fact137 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact187 : ¬(PreconnectedSpace (sp3)) :=
  have _h392 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h393 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h396 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h397 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact189 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact190 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact187 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact191 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic76 _ _ _ Shared03.fact155 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact192 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact191 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact193 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic76 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact194 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact195 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact34 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact36 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact33 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact198 : ¬(DiscreteTopology (sp3)) :=
  propLogic78 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact199 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact200 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact201 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact187 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact202 : ¬(CompactSpace (sp3)) :=
  propLogic76 _ _ _ Shared03.fact145 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact203 : LocallyCompactSpace (sp3) :=
  propLogic89 _ _ _ Shared02.fact11 Shared03.fact159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact204 : SigmaCompactSpace (sp3) :=
  propLogic89 _ _ _ Shared02.fact14 Shared03.fact164 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact205 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact206 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic108 _ _ _ Shared02.fact24 Shared03.fact156 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact207 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h436 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition151
  have _h437 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic141 _ _ _ Shared02.fact12 Shared03.fact160 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact209 : SecondCountableTopology (sp3) :=
  propLogic89 _ _ _ Shared02.fact9 Shared03.fact157 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact210 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic78 _ _ _ Shared02.fact32 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic117 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact208 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic111 _ _ _ Shared03.fact169 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic78 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h454 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h451 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact209 fact214 h454
  exact h451
private theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic76 _ _ _ Shared03.fact152 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact217 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic76 _ _ _ Shared03.fact151 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact218 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic89 _ _ _ Shared02.fact20 Shared03.fact150 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact219 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic89 _ _ _ Shared02.fact35 Shared03.fact176 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic89 _ _ _ Shared02.fact7 Shared03.fact143 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic89 _ _ _ Shared02.fact10 Shared03.fact173 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nonempty ℕ := by
  have h469 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h469
  have h468 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h469
    exact (inferInstance))
  exact h468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h471 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h471
private theorem fact224 : ¬(PreconnectedSpace (sp7)) :=
  have _h470 : Nonempty ℕ := condition222
  have _h472 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h475 : Nonempty ℕ := condition222
  have _h476 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic225 _ _ _ Shared03.fact233 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic68 _ _ _ fact226 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact229 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic68 _ _ _ Shared01.fact336 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic8 _ _ fact229 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact231 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic66 _ _ _ Shared03.fact343 Shared01.fact381 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic82 _ _ Shared03.fact251 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic68 _ _ _ fact232 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic82 _ _ Shared03.fact256 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic68 _ _ _ fact234 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic82 _ _ Shared03.fact258 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ fact236 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic59 _ _ Shared03.fact249 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic68 _ _ _ fact238 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic59 _ _ Shared03.fact249 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(DiscreteTopology (sp7)) :=
  propLogic68 _ _ _ fact240 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic17 _ _ _ Shared01.fact321 fact232 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic68 _ _ _ fact242 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact225 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact245 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic8 _ _ fact224 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact246 : ¬(CompactSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact268 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : LocallyCompactSpace (sp7) :=
  propLogic66 _ _ _ Shared03.fact316 Shared01.fact351 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : SigmaCompactSpace (sp7) :=
  propLogic66 _ _ _ Shared03.fact338 Shared01.fact377 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : BaireSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ Shared01.fact311 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(Subsingleton (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic8 _ _ fact240 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic80 _ _ _ _ _ Shared01.fact323 fact249 Shared01.fact377 fact250 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic68 _ _ _ fact251 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic171 _ _ _ Shared03.fact302 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h535 : Nonempty ℕ := condition222
  have _h536 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  propLogic226 _ _ _ Shared03.fact315 fact226 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact256 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ Shared03.fact229 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic94 _ _ _ _ _ _ Shared01.fact311 Shared01.fact375 fact256 Shared01.fact351 fact226 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic227 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact334 Shared01.fact375 Shared03.fact266 Shared01.fact345 fact257 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic88 _ _ _ Shared01.fact368 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : SecondCountableTopology (sp7) :=
  propLogic66 _ _ _ Shared03.fact307 Shared01.fact314 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic228 _ _ _ Shared03.fact251 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic68 _ _ _ fact262 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h557 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h550 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact261 fact263 h557
  exact h550
private theorem fact265 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic68 _ _ _ Shared01.fact326 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ Shared01.fact325 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ Shared01.fact319 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic68 _ _ _ Shared01.fact318 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic66 _ _ _ Shared03.fact282 Shared01.fact311 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic66 _ _ _ Shared03.fact334 Shared01.fact375 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : ¬(PreconnectedSpace (sp6)) :=
  have _h571 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h572 : Nonempty Bool := condition11
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h575 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h576 : Nonempty Bool := condition11
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact273 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic78 _ _ _ fact226 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic7 _ _ fact271 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact275 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic78 _ _ _ Shared01.fact336 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact275 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact277 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact381 Shared03.fact63 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact278 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic78 _ _ _ fact232 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact279 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic78 _ _ _ fact234 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic78 _ _ _ fact236 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic78 _ _ _ fact238 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact282 : ¬(DiscreteTopology (sp6)) :=
  propLogic78 _ _ _ fact240 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact283 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic78 _ _ _ fact242 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact284 : ¬(ContractibleSpace (sp6)) :=
  propLogic7 _ _ fact272 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact285 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic8 _ _ fact271 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact286 : CompactSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact321 Shared03.fact6 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact287 : LocallyCompactSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact351 Shared03.fact43 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact288 : SigmaCompactSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact377 Shared03.fact192 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic78 _ _ _ fact251 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact290 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic91 _ _ _ Shared03.fact186 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h615 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h616 : Nonempty Bool := condition11
  propLogic141 _ _ _ fact226 Shared03.fact188 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic115 _ _ _ _ _ _ _ _ _ _ Shared01.fact375 Shared03.fact58 Shared01.fact345 Shared03.fact1 fact257 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact295 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic110 _ _ _ Shared01.fact368 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h628 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h627 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogic49 (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) fact256 fact226 h628
  exact h627
private theorem fact297 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ Shared01.fact321 Shared03.fact6 fact296 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact298 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic78 _ _ _ fact262 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact299 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic78 _ _ _ Shared01.fact326 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact300 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic78 _ _ _ Shared01.fact325 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact301 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic78 _ _ _ Shared01.fact319 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact302 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic78 _ _ _ Shared01.fact318 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact311 Shared03.fact2 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact304 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact375 Shared03.fact58 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty TopologyByExample.MetricFan := by
  have h646 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h646
private theorem fact306 : ¬(PreconnectedSpace (sp4)) :=
  have _h645 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h647 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic76 _ _ _ Shared02.fact146 («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic82 _ _ Shared03.fact250 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h652 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h653 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic78 _ _ _ fact307 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact309 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h656 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h657 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic78 _ _ _ fact226 («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic113 _ _ _ fact250 Shared02.fact173 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact311 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact310 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact312 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic77 _ _ _ Shared01.fact381 Shared02.fact175 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h666 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h667 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic78 _ _ _ fact232 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact314 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h670 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h671 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic78 _ _ _ fact234 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h674 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h675 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic78 _ _ _ fact236 («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h678 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h679 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic78 _ _ _ fact238 («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(DiscreteTopology (sp4)) :=
  have _h682 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic106 _ _ fact240 («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h685 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h686 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ fact242 («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : SigmaCompactSpace (sp4) :=
  propLogic77 _ _ _ Shared01.fact377 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : RegularSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ Shared03.fact224 («conditional_rule.countable-power-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : RegularSpace (sp4) :=
  propLogic77 _ _ _ fact320 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : T1Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ Shared03.fact254 («conditional_rule.countable-power-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : T1Space (sp4) :=
  propLogic77 _ _ _ fact322 Shared02.fact156 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h700 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h701 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ Shared01.fact326 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic84 _ _ _ _ _ fact319 fact321 fact323 fact324 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact326 : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic7 _ _ fact307 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : ¬(ContractibleSpace (sp4)) :=
  propLogic78 _ _ _ fact326 («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic111 _ _ _ Shared02.fact159 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(CompactSpace (sp4)) :=
  have _h711 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h712 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic76 _ _ _ Shared02.fact139 («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(LocallyCompactSpace (sp4)) :=
  have _h715 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h716 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic111 _ _ _ Shared02.fact133 («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic108 _ _ _ fact251 Shared02.fact165 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic78 _ _ _ Shared01.fact345 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h724 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h725 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic76 _ _ _ Shared02.fact138 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic125 _ _ _ fact333 fact331 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
private theorem fact335 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact334 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact336 : SecondCountableTopology (sp4) :=
  propLogic77 _ _ _ Shared01.fact314 Shared02.fact154 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : T2Space (sp4) :=
  propLogic77 _ _ _ Shared01.fact323 Shared02.fact155 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic112 _ _ _ _ _ fact319 fact336 fact337 fact330 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact339 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact335 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact340 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h739 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h740 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ Shared01.fact368 («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h743 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h744 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic150 _ _ _ _ _ Shared01.fact321 fact296 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h747 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h748 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ fact262 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h751 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h752 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ Shared01.fact325 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h755 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h756 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ Shared01.fact319 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h759 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h760 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic110 _ _ _ Shared01.fact318 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic77 _ _ _ Shared01.fact311 Shared02.fact142 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact347 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic77 _ _ _ Shared01.fact375 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(PreconnectedSpace (sp5)) :=
  have _h767 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h768 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact349 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h771 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h772 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic78 _ _ _ fact226 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact348 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact352 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic78 _ _ _ Shared01.fact336 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact352 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact354 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact381 Shared02.fact175 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic78 _ _ _ fact232 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic78 _ _ _ fact234 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic78 _ _ _ fact236 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic78 _ _ _ fact238 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(DiscreteTopology (sp5)) :=
  propLogic78 _ _ _ fact240 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic78 _ _ _ fact242 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact362 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact348 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact363 : ¬(CompactSpace (sp5)) :=
  propLogic76 _ _ _ Shared02.fact139 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic76 _ _ _ Shared02.fact133 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact365 : SigmaCompactSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact377 Shared02.fact172 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic78 _ _ _ fact251 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic91 _ _ _ Shared02.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h811 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition223
  have _h812 : Nonempty TopologyByExample.MetricFan := condition305
  propLogic173 _ _ _ _ _ fact232 Shared02.fact167 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact368 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact370 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic151 _ _ _ _ _ _ _ Shared01.fact314 Shared02.fact154 Shared02.fact140 Shared02.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact372 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic110 _ _ _ Shared01.fact368 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : SecondCountableTopology (sp5) :=
  propLogic89 _ _ _ Shared01.fact314 Shared02.fact154 («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact374 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic78 _ _ _ fact262 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h827 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h822 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact373 fact374 h827
  exact h822
private theorem fact376 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic78 _ _ _ Shared01.fact326 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic78 _ _ _ Shared01.fact325 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic78 _ _ _ Shared01.fact319 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic78 _ _ _ Shared01.fact318 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact380 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact311 Shared02.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact381 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact375 Shared02.fact171 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition382 : Nonempty (ℕ → Bool) := by
  have h843 : Nonempty (ℕ → Bool) := inferInstance
  exact h843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h844 : Nonempty (ℕ → Bool) := condition382
  let : Nonempty (ℕ → Bool) := h844
  have h845 : Nonempty ℕ := condition222
  let : Nonempty ℕ := h845
  have h842 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h842
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition384 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h846 : Nonempty ((ℕ → Bool) × (ℕ)) := condition383
  let : Nonempty ((ℕ → Bool) × (ℕ)) := h846
  have h841 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition385 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
  have h849 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition151
  let : Nonempty TopologyByExample.SineInsertionConstruction.Space := h849
  have h848 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h848
private theorem fact386 : ¬(PreconnectedSpace (sp0)) :=
  have _h847 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition384
  have _h850 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition385
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h853 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition384
  have _h854 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition385
  propLogic90 _ («conditional_rule.sum-not-path-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact388 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact353 («conditional_rule.sum-locally-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact389 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact390 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic68 _ _ _ Shared01.fact337 («conditional_rule.sum-has-countable-dispersion-set» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact391 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact390 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact392 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact472 Shared01.fact382 («conditional_rule.sum-totally-path-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact393 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact379 («conditional_rule.sum-totally-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact394 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact384 («conditional_rule.sum-totally-separated» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact387 («conditional_rule.sum-zero-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact396 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact371 («conditional_rule.sum-scattered» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact397 : ¬(DiscreteTopology (sp0)) :=
  propLogic68 _ _ _ Shared01.fact330 («conditional_rule.sum-discrete» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact398 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact367 («conditional_rule.sum-punctiform» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact399 : ¬(ContractibleSpace (sp0)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic8 _ _ fact386 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact401 : ¬(CompactSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact449 («conditional_rule.sum-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact402 : LocallyCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact459 Shared01.fact352 («conditional_rule.sum-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact403 : SigmaCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact466 Shared01.fact378 («conditional_rule.sum-sigma-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact359 («conditional_rule.sum-nowhere-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact405 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic70 _ _ _ Shared00.fact457 Shared01.fact346 («conditional_rule.sum-has-isolated-point-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact406 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact366 («conditional_rule.sum-open-orbits» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact407 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp0)))
private theorem fact408 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact407 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact409 : SecondCountableTopology (sp0) :=
  propLogic66 _ _ _ Shared00.fact461 Shared01.fact372 («conditional_rule.sum-second-countable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact410 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic117 _ _ _ fact409 fact406 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact411 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact408 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact412 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic88 _ _ _ Shared01.fact369 («conditional_rule.sum-not-rigid-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact413 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic68 _ _ _ Shared01.fact332 («conditional_rule.sum-embeddable-in-real-line» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h909 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h906 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic41 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact409 fact413 h909
  exact h906
private theorem fact415 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact327 («conditional_rule.sum-dim-at-most-one» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact416 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact333 («conditional_rule.sum-finite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact417 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact320 («conditional_rule.sum-countable-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact418 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact385 («conditional_rule.sum-weakly-infinite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact419 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact451 Shared01.fact312 («conditional_rule.sum-completely-metrizable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact420 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact463 Shared01.fact376 («conditional_rule.sum-separable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact0, fact1, Shared03.fact160, fact2, fact3, Shared03.fact174, Shared03.fact171, Shared03.fact175, Shared03.fact177, Shared03.fact172, Shared03.fact153, Shared03.fact168, Shared03.fact155, fact4, fact5, Shared03.fact145, Shared03.fact159, Shared03.fact164, Shared03.fact167, Shared03.fact156, fact6, fact7, Shared03.fact149, fact8, Shared03.fact169, fact9, Shared03.fact154, Shared03.fact152, Shared03.fact151, Shared03.fact150, Shared03.fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact0) (dec_false fact1) (dec_true Shared03.fact160) (dec_false fact2) (dec_false fact3) (dec_false Shared03.fact174) (dec_false Shared03.fact171) (dec_false Shared03.fact175) (dec_false Shared03.fact177) (dec_false Shared03.fact172) (dec_false Shared03.fact153) (dec_false Shared03.fact168) (dec_false Shared03.fact155) (dec_false fact4) (dec_false fact5) (dec_false Shared03.fact145) (dec_true Shared03.fact159) (dec_true Shared03.fact164) (dec_false Shared03.fact167) (dec_false Shared03.fact156) (dec_false fact6) (dec_false fact7) (dec_false Shared03.fact149) (dec_false fact8) (dec_false Shared03.fact169) (dec_false fact9) (dec_false Shared03.fact154) (dec_false Shared03.fact152) (dec_false Shared03.fact151) (dec_true Shared03.fact150) (dec_true Shared03.fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared03.fact143, Shared03.fact173⟩, realises61⟩
-- 0010000000000000110100000000011: sum(disjoint-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨fact12, fact13, Shared02.fact499, fact14, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact15, fact24, fact25, fact26, Shared02.fact496, Shared02.fact512, Shared02.fact508, Shared02.fact494, fact27, fact28, Shared02.fact484, fact29, fact30, fact32, fact31, Shared02.fact490, Shared02.fact491, Shared02.fact487, Shared02.fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false fact12) (dec_false fact13) (dec_true Shared02.fact499) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact15) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_true Shared02.fact496) (dec_true Shared02.fact512) (dec_false Shared02.fact508) (dec_true Shared02.fact494) (dec_false fact27) (dec_false fact28) (dec_false Shared02.fact484) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact31) (dec_false Shared02.fact490) (dec_false Shared02.fact491) (dec_true Shared02.fact487) (dec_true Shared02.fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨Shared02.fact479, Shared02.fact510⟩, realises68⟩
-- 0000010000000000000100000001111: sum(discrete-rational-extension, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(PreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact35, fact36, fact37, fact38, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact39, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact57, fact58, fact59, fact60, fact61, fact64, fact63, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013790240 : Nat).testBit i.val) :=
  Core.mk_realises 2013790240 (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact39) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact64) (dec_false fact63) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact69, fact70⟩, realises127⟩
-- 0000000000001000000100000001111: sum(circle, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact72, fact73, fact74, fact75, fact78, fact77, fact79, fact80, fact81, fact82, fact83, fact84, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact96, fact97, fact98, fact99, fact100, fact103, fact102, fact104, fact105, fact106, fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  Core.mk_realises 2013794304 (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact78) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact103) (dec_false fact102) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact108, fact109⟩, realises128⟩
-- 0000011110011000000100000111111: discrete-rational-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact111, fact112, Shared03.fact129, fact113, fact114, fact41, Shared03.fact141, Shared03.fact140, Shared03.fact121, Shared03.fact136, Shared03.fact126, fact115, fact86, fact116, fact117, Shared03.fact117, Shared03.fact114, Shared03.fact116, Shared03.fact134, Shared03.fact128, fact118, fact119, Shared03.fact120, fact120, Shared03.fact135, fact121, fact85, Shared03.fact125, Shared03.fact127, Shared03.fact122, Shared03.fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact111) (dec_false fact112) (dec_false Shared03.fact129) (dec_false fact113) (dec_false fact114) (dec_true fact41) (dec_true Shared03.fact141) (dec_true Shared03.fact140) (dec_true Shared03.fact121) (dec_false Shared03.fact136) (dec_false Shared03.fact126) (dec_true fact115) (dec_true fact86) (dec_false fact116) (dec_false fact117) (dec_false Shared03.fact117) (dec_false Shared03.fact114) (dec_false Shared03.fact116) (dec_false Shared03.fact134) (dec_true Shared03.fact128) (dec_false fact118) (dec_false fact119) (dec_false Shared03.fact120) (dec_false fact120) (dec_false Shared03.fact135) (dec_true fact121) (dec_true fact85) (dec_true Shared03.fact125) (dec_true Shared03.fact127) (dec_true Shared03.fact122) (dec_true Shared03.fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨Shared03.fact119, Shared03.fact137⟩, realises166⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact122, fact125, Shared03.fact324, fact126, fact130, Shared03.fact344, Shared03.fact340, Shared03.fact347, Shared03.fact306, Shared03.fact333, Shared03.fact292, Shared03.fact332, Shared03.fact299, fact131, fact132, Shared03.fact269, Shared03.fact320, Shared03.fact339, Shared03.fact326, Shared03.fact303, fact133, fact134, fact135, fact136, fact137, Shared03.fact312, Shared03.fact293, Shared03.fact290, Shared03.fact296, Shared03.fact286, Shared03.fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact122) (dec_false fact125) (dec_false Shared03.fact324) (dec_false fact126) (dec_false fact130) (dec_true Shared03.fact344) (dec_true Shared03.fact340) (dec_true Shared03.fact347) (dec_true Shared03.fact306) (dec_true Shared03.fact333) (dec_false Shared03.fact292) (dec_true Shared03.fact332) (dec_true Shared03.fact299) (dec_false fact131) (dec_false fact132) (dec_false Shared03.fact269) (dec_true Shared03.fact320) (dec_true Shared03.fact339) (dec_false Shared03.fact326) (dec_true Shared03.fact303) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true Shared03.fact312) (dec_true Shared03.fact293) (dec_true Shared03.fact290) (dec_true Shared03.fact296) (dec_true Shared03.fact286) (dec_true Shared03.fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared03.fact283, Shared03.fact336⟩, realises171⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact138, fact140, Shared03.fact323, fact141, fact142, Shared03.fact342, Shared03.fact322, Shared03.fact346, Shared03.fact305, Shared03.fact321, Shared03.fact291, Shared03.fact327, Shared03.fact298, fact143, fact144, Shared03.fact279, Shared03.fact319, Shared03.fact337, Shared00.fact97, Shared00.fact98, fact145, fact146, fact147, fact148, Shared00.fact107, Shared00.fact99, Shared03.fact276, Shared03.fact289, Shared03.fact295, Shared03.fact285, Shared03.fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact138) (dec_false fact140) (dec_false Shared03.fact323) (dec_false fact141) (dec_false fact142) (dec_true Shared03.fact342) (dec_true Shared03.fact322) (dec_true Shared03.fact346) (dec_true Shared03.fact305) (dec_true Shared03.fact321) (dec_false Shared03.fact291) (dec_true Shared03.fact327) (dec_true Shared03.fact298) (dec_false fact143) (dec_false fact144) (dec_true Shared03.fact279) (dec_true Shared03.fact319) (dec_true Shared03.fact337) (dec_false Shared00.fact97) (dec_true Shared00.fact98) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false Shared00.fact107) (dec_true Shared00.fact99) (dec_true Shared03.fact276) (dec_true Shared03.fact289) (dec_true Shared03.fact295) (dec_true Shared03.fact285) (dec_true Shared03.fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared03.fact281, Shared03.fact335⟩, realises175⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact49, Shared02.fact51, Shared03.fact315, fact149, fact150, Shared03.fact343, Shared03.fact330, Shared03.fact329, Shared03.fact304, Shared03.fact300, Shared03.fact266, Shared03.fact331, Shared03.fact297, Shared00.fact43, Shared02.fact74, Shared03.fact268, Shared03.fact316, Shared03.fact338, Shared03.fact325, Shared03.fact302, Shared00.fact59, Shared00.fact36, Shared01.fact422, Shared03.fact301, Shared00.fact73, Shared00.fact64, Shared03.fact287, Shared03.fact288, Shared03.fact294, Shared03.fact284, Shared03.fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact49) (dec_false Shared02.fact51) (dec_true Shared03.fact315) (dec_false fact149) (dec_false fact150) (dec_true Shared03.fact343) (dec_true Shared03.fact330) (dec_true Shared03.fact329) (dec_true Shared03.fact304) (dec_true Shared03.fact300) (dec_true Shared03.fact266) (dec_true Shared03.fact331) (dec_true Shared03.fact297) (dec_false Shared00.fact43) (dec_false Shared02.fact74) (dec_false Shared03.fact268) (dec_true Shared03.fact316) (dec_true Shared03.fact338) (dec_false Shared03.fact325) (dec_true Shared03.fact302) (dec_true Shared00.fact59) (dec_true Shared00.fact36) (dec_true Shared01.fact422) (dec_true Shared03.fact301) (dec_false Shared00.fact73) (dec_true Shared00.fact64) (dec_true Shared03.fact287) (dec_true Shared03.fact288) (dec_true Shared03.fact294) (dec_true Shared03.fact284) (dec_true Shared03.fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared03.fact282, Shared03.fact334⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact173, fact174, fact175, fact176, fact177, fact180, fact179, fact181, fact182, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact180) (dec_false fact179) (dec_true fact181) (dec_true fact182) (dec_true fact183) (dec_true fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact185, fact186⟩, realises199⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨fact187, fact188, fact189, fact190, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact191, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact211, fact212, fact213, fact215, fact214, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact191) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨fact220, fact221⟩, realises200⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact224, fact225, fact227, fact228, fact230, fact231, fact233, fact235, fact237, fact239, fact241, fact243, fact229, fact244, fact245, fact246, fact247, fact248, fact252, fact253, fact254, fact255, fact258, fact259, fact260, fact264, fact263, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false fact224) (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact230) (dec_true fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact229) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_true fact248) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact264) (dec_false fact263) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720928 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact269, fact270⟩, realises205⟩
-- 0000010000000001110100000000000: sum(countable-power-pseudo-arc, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) := ⟨fact271, fact272, fact273, fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact275, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) = (fun i ↦ (753696 : Nat).testBit i.val) :=
  Core.mk_realises 753696 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact275) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753696 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact303, fact304⟩, realises206⟩
-- 0000010000000000010000000000000: product(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact306, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact325, fact327, fact328, fact329, fact330, fact319, fact331, fact332, fact334, fact335, fact338, fact339, fact340, fact341, fact342, fact324, fact343, fact344, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact319) (dec_false fact331) (dec_false fact332) (dec_false fact334) (dec_false fact335) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact324) (dec_false fact343) (dec_false fact344) (dec_false fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact346, fact347⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact348, fact349, fact350, fact351, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact352, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact375, fact374, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact352) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact375) (dec_false fact374) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact380, fact381⟩, realises208⟩
-- 0000010000000000110000000000000: sum(sum(product(cantor-set, discrete-naturals), pseudo-arc), sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (¬(PreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (LocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact386, fact387, fact388, fact389, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact390, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact407, fact408, fact410, fact411, fact412, fact414, fact413, fact415, fact416, fact417, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (196640 : Nat).testBit i.val) :=
  Core.mk_realises 196640 (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact390) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact407) (dec_false fact408) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact414) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196640 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact419, fact420⟩, realises209⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
