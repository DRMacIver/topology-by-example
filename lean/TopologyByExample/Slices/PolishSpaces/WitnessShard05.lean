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
private noncomputable abbrev sp9 := (TopologyByExample.DisjointCubes) ⊕ (Bool)
private theorem fact0 : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic2 _ _ Shared02.fact68 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact4 : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_homogeneousSpace
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem fact8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DisjointCubes)))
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
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared02.fact70 Shared02.fact67 h16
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
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h25 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h26 : Nonempty Bool := condition11
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact14 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact15 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic42 _ _ _ Shared02.fact68 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact16 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact17 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact86 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact18 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact82 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact87 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact89 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact83 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact22 : ¬(DiscreteTopology (sp9)) :=
  propLogic42 _ _ _ Shared02.fact66 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact23 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact78 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact24 : ¬(ContractibleSpace (sp9)) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact25 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact26 : ¬(CompactSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h55 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h56 : Nonempty Bool := condition11
  propLogic175 _ _ _ _ _ Shared02.fact82 Shared03.fact86 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic38 _ _ _ Shared02.fact79 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact31 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic42 _ _ _ Shared02.fact67 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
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
  have h64 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) Shared01.fact376 fact31 h67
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
private theorem fact35 : ¬(PreconnectedSpace (sp1)) :=
  have _h70 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h72 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition34
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h75 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h76 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition34
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact64 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact39 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic63 _ _ _ Shared02.fact235 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact41 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ Shared01.fact76 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact42 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic60 _ _ _ fact41 Shared02.fact242 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact245 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact251 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact71 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ Shared01.fact61 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact48 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact246 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact49 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact51 : ¬(CompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact49 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact53 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact51 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact69 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact55 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic173 _ _ _ Shared01.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h118 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h118
private theorem fact57 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h117 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h119 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition56
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact76 Shared02.fact223 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact58 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h124 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h125 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition56
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact72 Shared02.fact225 Shared01.fact76 Shared02.fact223 Shared01.fact55 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic121 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact62 : SecondCountableTopology (sp1) :=
  propLogic60 _ _ _ Shared01.fact58 Shared02.fact224 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic63 _ _ _ Shared02.fact234 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h136 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h131 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact62 fact63 h136
  exact h131
private theorem fact65 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact60 Shared02.fact230 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact66 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact62 Shared02.fact231 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact57 Shared02.fact232 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact68 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact77 Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact54 Shared02.fact222 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic60 _ _ _ Shared01.fact72 Shared02.fact225 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty Circle := by
  have h150 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h150
private theorem fact72 : ¬(PreconnectedSpace (sp8)) :=
  have _h151 : Nonempty Circle := condition71
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h155 : Nonempty Circle := condition71
  have _h156 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact64 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact75 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact76 : T1Space (sp8) :=
  propLogic60 _ _ _ Shared01.fact43 Shared01.fact73 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact45 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic13 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact79 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact44 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact80 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact46 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact48 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact82 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact41 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact83 : ¬(DiscreteTopology (sp8)) :=
  propLogic61 _ _ _ Shared01.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact84 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact85 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic57 _ _ _ _ Shared01.fact56 Shared01.fact58 Shared01.fact73 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact86 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact87 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic60 _ _ _ Shared01.fact29 fact86 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact88 : ¬(ContractibleSpace (sp8)) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact89 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact90 : ¬(CompactSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact52 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact91 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact49 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact92 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic63 _ _ _ Shared01.fact51 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic61 _ _ _ Shared01.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact94 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic105 _ _ _ Shared01.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nontrivial Circle := by
  have h201 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h201
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h202 : Nontrivial Circle := condition95
  have _h203 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact11 Shared01.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h208 : Nontrivial Circle := condition95
  have _h209 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact17 Shared01.fact72 Shared01.fact11 Shared01.fact76 Shared01.fact55 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic121 _ _ _ Shared01.fact40 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact101 : SecondCountableTopology (sp8) :=
  propLogic60 _ _ _ Shared01.fact18 Shared01.fact58 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact102 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic61 _ _ _ Shared01.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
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
  have h215 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact101 fact102 h220
  exact h215
private theorem fact104 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic60 _ _ _ Shared01.fact14 Shared01.fact60 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact105 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic60 _ _ _ Shared01.fact15 Shared01.fact62 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact106 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic60 _ _ _ Shared01.fact19 Shared01.fact57 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic60 _ _ _ Shared01.fact47 Shared01.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic60 _ _ _ Shared01.fact9 Shared01.fact54 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact109 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic60 _ _ _ Shared01.fact17 Shared01.fact72 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact110 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic2 _ _ Shared01.fact52 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact111 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic67 _ _ _ Shared01.fact56 fact110 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact113 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact115 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ Shared01.fact76 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact116 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact117 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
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
    have h253 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic57 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) Shared01.fact56 Shared01.fact58 Shared01.fact73 h254
    exact h253
private theorem fact122 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared02.fact360 Shared02.fact319 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact123 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic2 _ _ Shared02.fact12 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact124 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic123 _ _ _ fact123 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ _ Shared02.fact354 fact124 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact126 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7 _ _ _ Shared02.fact354 fact124 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact127 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ Shared02.fact307 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact128 : ParacompactSpace ℕ :=
  propLogic0 _ _ Shared03.fact257 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem fact129 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic60 _ _ _ fact127 fact128 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic220 _ _ _ _ fact129 Shared02.fact354 Shared02.fact304 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact131 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact132 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic20 _ _ _ Shared02.fact320 Shared02.fact304 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact133 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact318 Shared02.fact328 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact134 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact135 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic210 _ _ _ _ _ _ _ Shared02.fact332 Shared03.fact255 Shared02.fact345 Shared02.fact318 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact136 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact137 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic123 _ _ _ Shared01.fact204 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact138 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic67 _ _ _ Shared02.fact346 Shared02.fact318 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact139 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic2 _ _ Shared02.fact318 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic104 _ _ _ Shared02.fact362 fact139 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact141 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic222 _ _ _ _ Shared02.fact307 Shared01.fact212 fact139 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact142 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact143 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact144 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic66 _ _ _ Shared02.fact345 Shared02.fact318 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact147 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic223 _ _ _ Shared02.fact361 Shared02.fact318 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact148 : TopologyByExample.AlmostDiscreteSpace (OnePoint (ℕ)) :=
  propLogic224 _ _ _ Shared03.fact236 Shared03.fact237 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact149 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint (ℕ)) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint (ℕ))))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic7 _ _ _ fact149 fact139 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact151 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic3 _ _ Shared02.fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact152 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic220 _ _ _ _ fact128 Shared03.fact263 Shared03.fact238 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h318 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h318
private theorem fact154 : ¬(PreconnectedSpace (sp0)) :=
  have _h319 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition153
  have _h320 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact155 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h323 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition153
  have _h324 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact156 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact157 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact158 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact159 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact15 fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact160 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact164 : ¬(DiscreteTopology (sp0)) :=
  propLogic42 _ _ _ Shared03.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact165 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact166 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic53 _ _ _ Shared03.fact17 fact86 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact167 : ¬(ContractibleSpace (sp0)) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact168 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact169 : ¬(CompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact170 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact49 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact171 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact51 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact172 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact173 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic56 _ _ _ Shared01.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h363 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h363
private theorem fact175 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h364 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition174
  have _h365 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact8 Shared01.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact177 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h370 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition174
  have _h371 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact10 Shared01.fact72 Shared03.fact8 Shared01.fact76 Shared03.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact178 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact179 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact180 : SecondCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared03.fact9 Shared01.fact58 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact181 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic42 _ _ _ Shared03.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h382 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h377 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact180 fact181 h382
  exact h377
private theorem fact183 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact18 Shared01.fact60 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact184 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact19 Shared01.fact62 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact185 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact20 Shared01.fact57 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact36 Shared01.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact7 Shared01.fact54 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact188 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact10 Shared01.fact72 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact189 : ¬(PreconnectedSpace (sp2)) :=
  have _h396 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition153
  have _h397 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact190 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h400 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition153
  have _h401 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact191 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact192 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact193 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic37 _ _ _ Shared02.fact68 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact86 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact196 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact200 : ¬(DiscreteTopology (sp2)) :=
  propLogic42 _ _ _ Shared03.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact202 : ¬(ContractibleSpace (sp2)) :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact204 : ¬(CompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact205 : LocallyCompactSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact11 Shared02.fact72 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact206 : SigmaCompactSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact14 Shared02.fact85 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact208 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic43 _ _ _ Shared03.fact24 Shared02.fact69 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h440 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition153
  have _h441 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic140 _ _ _ Shared03.fact12 Shared02.fact73 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact211 : SecondCountableTopology (sp2) :=
  propLogic53 _ _ _ Shared03.fact9 Shared02.fact70 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact212 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic42 _ _ _ Shared03.fact33 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic104 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact79 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact216 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic42 _ _ _ Shared03.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h458 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h455 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact211 fact216 h458
  exact h455
private theorem fact218 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact65 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact219 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact64 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact220 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact20 Shared02.fact63 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact221 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact36 Shared02.fact88 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact222 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact7 Shared02.fact58 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact223 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact10 Shared02.fact84 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition224 : Nonempty ℕ := by
  have h473 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h473
  have h472 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h473
    exact (inferInstance))
  exact h472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition225 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h475 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h475
private theorem fact226 : ¬(PreconnectedSpace (sp7)) :=
  have _h474 : Nonempty ℕ := condition224
  have _h476 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h479 : Nonempty ℕ := condition224
  have _h480 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic225 _ _ _ Shared02.fact228 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic63 _ _ _ fact228 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact231 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic63 _ _ _ Shared00.fact58 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact233 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic60 _ _ _ Shared03.fact284 Shared00.fact69 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic28 _ _ Shared02.fact245 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic63 _ _ _ fact234 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic28 _ _ Shared02.fact251 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic63 _ _ _ fact236 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic28 _ _ Shared02.fact253 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic63 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic27 _ _ Shared02.fact243 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic63 _ _ _ fact240 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic27 _ _ Shared02.fact243 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(DiscreteTopology (sp7)) :=
  propLogic63 _ _ _ fact242 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ _ Shared00.fact39 fact234 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact245 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic63 _ _ _ fact244 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(ContractibleSpace (sp7)) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact247 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact248 : ¬(CompactSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : LocallyCompactSpace (sp7) :=
  propLogic60 _ _ _ Shared03.fact271 Shared00.fact63 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : SigmaCompactSpace (sp7) :=
  propLogic60 _ _ _ Shared03.fact281 Shared00.fact67 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic18 _ _ Shared02.fact219 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h532 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic63 _ _ _ fact252 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact254 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic173 _ _ _ Shared02.fact328 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h538 : Nonempty ℕ := condition224
  have _h539 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  propLogic226 _ _ _ Shared03.fact270 fact228 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact257 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ Shared02.fact223 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic103 _ _ _ _ _ _ Shared00.fact43 Shared00.fact66 fact257 Shared00.fact63 fact228 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic227 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact279 Shared00.fact66 Shared03.fact236 Shared00.fact60 fact258 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact261 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic123 _ _ _ Shared00.fact64 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact262 : SecondCountableTopology (sp7) :=
  propLogic60 _ _ _ Shared03.fact255 Shared00.fact48 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic228 _ _ _ Shared02.fact245 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic63 _ _ _ fact263 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h560 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h553 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact262 fact264 h560
  exact h553
private theorem fact266 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic63 _ _ _ Shared00.fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic63 _ _ _ Shared00.fact54 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic63 _ _ _ Shared00.fact50 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic63 _ _ _ Shared00.fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic60 _ _ _ Shared03.fact241 Shared00.fact43 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic60 _ _ _ Shared03.fact279 Shared00.fact66 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : ¬(PreconnectedSpace (sp6)) :=
  have _h574 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h575 : Nonempty Bool := condition11
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact273 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h578 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h579 : Nonempty Bool := condition11
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact274 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic42 _ _ _ fact228 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact275 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact276 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic42 _ _ _ Shared00.fact58 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact277 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact278 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact69 Shared03.fact101 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact279 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic42 _ _ _ fact234 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic42 _ _ _ fact236 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic42 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic42 _ _ _ fact240 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact283 : ¬(DiscreteTopology (sp6)) :=
  propLogic42 _ _ _ fact242 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact284 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic42 _ _ _ fact244 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact285 : ¬(ContractibleSpace (sp6)) :=
  propLogic3 _ _ fact273 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact286 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact287 : CompactSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact39 Shared03.fact43 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact288 : LocallyCompactSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact63 Shared03.fact80 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact289 : SigmaCompactSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact67 Shared02.fact129 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact290 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic42 _ _ _ fact252 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact291 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic56 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h618 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h619 : Nonempty Bool := condition11
  propLogic140 _ _ _ fact228 Shared02.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact293 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact294 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ Shared00.fact66 Shared03.fact94 Shared00.fact60 Shared03.fact38 fact258 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact296 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic38 _ _ _ Shared00.fact64 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h631 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h630 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogic85 (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) fact257 fact228 h631
  exact h630
private theorem fact298 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ Shared00.fact39 Shared03.fact43 fact297 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact299 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic42 _ _ _ fact263 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact300 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic42 _ _ _ Shared00.fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact301 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic42 _ _ _ Shared00.fact54 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact302 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic42 _ _ _ Shared00.fact50 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic42 _ _ _ Shared00.fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact304 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact43 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact305 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic53 _ _ _ Shared00.fact66 Shared03.fact94 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition306 : Nonempty TopologyByExample.MetricFan := by
  have h649 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h649
private theorem fact307 : ¬(PreconnectedSpace (sp3)) :=
  have _h648 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h650 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic37 _ _ _ Shared01.fact130 («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic28 _ _ Shared02.fact244 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h655 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h656 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic42 _ _ _ fact308 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h659 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h660 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic42 _ _ _ fact228 («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact311 : ¬(Subsingleton (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic40 _ _ _ fact311 Shared01.fact155 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact314 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic36 _ _ _ Shared00.fact69 Shared03.fact332 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h671 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h672 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic42 _ _ _ fact234 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h675 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h676 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic42 _ _ _ fact236 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h679 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h680 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic42 _ _ _ fact238 («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h683 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h684 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic42 _ _ _ fact240 («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(DiscreteTopology (sp3)) :=
  have _h687 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic39 _ _ fact242 («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h690 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h691 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ fact244 («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : SigmaCompactSpace (sp3) :=
  propLogic36 _ _ _ Shared00.fact67 Shared03.fact297 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : RegularSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ Shared02.fact226 («conditional_rule.countable-power-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : RegularSpace (sp3) :=
  propLogic36 _ _ _ fact322 Shared01.fact151 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : T1Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ Shared02.fact248 («conditional_rule.countable-power-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : T1Space (sp3) :=
  propLogic36 _ _ _ fact324 Shared03.fact329 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h705 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h706 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ Shared00.fact55 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic113 _ _ _ _ _ fact321 fact323 fact325 fact326 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp3)))
private theorem fact328 : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic3 _ _ fact308 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(ContractibleSpace (sp3)) :=
  propLogic42 _ _ _ fact328 («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic41 _ _ _ Shared01.fact143 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ¬(CompactSpace (sp3)) :=
  have _h716 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h717 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic37 _ _ _ Shared03.fact288 («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(LocallyCompactSpace (sp3)) :=
  have _h720 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h721 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic41 _ _ _ Shared03.fact304 («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic43 _ _ _ fact252 Shared03.fact323 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic42 _ _ _ Shared00.fact60 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h729 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h730 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic37 _ _ _ Shared03.fact287 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic124 _ _ _ fact335 fact333 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact337 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact336 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact338 : SecondCountableTopology (sp3) :=
  propLogic36 _ _ _ Shared00.fact48 Shared03.fact300 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : T2Space (sp3) :=
  propLogic36 _ _ _ Shared00.fact52 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic118 _ _ _ _ _ fact321 fact338 fact339 fact332 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact341 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact342 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h744 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h745 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ Shared00.fact64 («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h748 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h749 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic150 _ _ _ _ _ Shared00.fact39 fact297 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h752 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h753 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ fact263 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h756 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h757 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ Shared00.fact54 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h760 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h761 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ Shared00.fact50 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact347 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h764 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h765 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic38 _ _ _ Shared00.fact49 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic36 _ _ _ Shared00.fact43 Shared03.fact294 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact349 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic36 _ _ _ Shared00.fact66 Shared03.fact327 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : ¬(PreconnectedSpace (sp4)) :=
  have _h772 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h773 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h776 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h777 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact352 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic42 _ _ _ fact228 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact354 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic42 _ _ _ Shared00.fact58 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact356 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic53 _ _ _ Shared00.fact69 Shared03.fact332 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic42 _ _ _ fact234 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic42 _ _ _ fact236 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic42 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic42 _ _ _ fact240 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(DiscreteTopology (sp4)) :=
  propLogic42 _ _ _ fact242 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic42 _ _ _ fact244 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact363 : ¬(ContractibleSpace (sp4)) :=
  propLogic3 _ _ fact351 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact364 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact365 : ¬(CompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared03.fact288 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared03.fact304 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : SigmaCompactSpace (sp4) :=
  propLogic53 _ _ _ Shared00.fact67 Shared03.fact297 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic42 _ _ _ fact252 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic56 _ _ _ Shared01.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h816 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition225
  have _h817 : Nonempty TopologyByExample.MetricFan := condition306
  propLogic175 _ _ _ _ _ fact234 Shared03.fact330 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact372 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic151 _ _ _ _ _ _ _ Shared00.fact48 Shared03.fact300 Shared03.fact292 Shared01.fact136 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic3 _ _ fact371 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact374 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic38 _ _ _ Shared00.fact64 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : SecondCountableTopology (sp4) :=
  propLogic53 _ _ _ Shared00.fact48 Shared03.fact300 («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic42 _ _ _ fact263 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h832 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h827 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact375 fact376 h832
  exact h827
private theorem fact378 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic42 _ _ _ Shared00.fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic42 _ _ _ Shared00.fact54 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact380 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic42 _ _ _ Shared00.fact50 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact381 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic42 _ _ _ Shared00.fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic53 _ _ _ Shared00.fact43 Shared03.fact294 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic53 _ _ _ Shared00.fact66 Shared03.fact327 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition384 : Nonempty (OnePoint ℕ) := by
  have h848 : Nonempty (OnePoint ℕ) := inferInstance
  exact h848
private theorem fact385 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h847 : Nonempty ℕ := condition224
  have _h849 : Nonempty (OnePoint ℕ) := condition384
  propLogic229 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition386 : Nonempty (ℕ × OnePoint ℕ) := by
  have h852 : Nonempty ℕ := condition224
  let : Nonempty ℕ := h852
  have h853 : Nonempty (OnePoint ℕ) := condition384
  let : Nonempty (OnePoint ℕ) := h853
  have h851 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition387 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := by
  have h855 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
  exact h855
private theorem fact388 : ¬(PreconnectedSpace (sp5)) :=
  have _h854 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h856 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic42 _ _ _ fact385 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact389 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h860 : Nonempty ℕ := condition224
  have _h861 : Nonempty (OnePoint ℕ) := condition384
  propLogic229 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact390 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h863 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h864 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic42 _ _ _ fact389 («conditional_rule.product-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact391 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic45 _ _ Shared03.fact263 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact392 : T1Space (OnePoint ℕ) :=
  propLogic45 _ _ Shared03.fact259 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact393 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic23 _ _ _ fact391 fact392 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact394 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic73 _ _ Shared03.fact238 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact395 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic66 _ _ _ fact393 fact394 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact396 : ¬(LocallyConnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h878 : Nonempty ℕ := condition224
  have _h879 : Nonempty (OnePoint ℕ) := condition384
  propLogic165 _ _ _ fact395 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact397 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h881 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h882 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic42 _ _ _ fact396 («conditional_rule.product-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact398 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact399 : ¬(Subsingleton (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact400 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic40 _ _ _ fact399 Shared03.fact206 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact401 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact402 : Countable (OnePoint ℕ) :=
  propLogic45 _ _ Shared03.fact245 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact403 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogic23 _ _ _ fact402 fact392 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℕ)))
private theorem fact404 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared03.fact284 fact403 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact405 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic36 _ _ _ fact404 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact406 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h899 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h900 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic37 _ _ _ Shared03.fact216 («conditional_rule.product-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact407 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h903 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h904 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic37 _ _ _ Shared03.fact218 («conditional_rule.product-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h907 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h908 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic37 _ _ _ Shared03.fact214 («conditional_rule.product-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact409 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic85 _ _ _ Shared03.fact188 Shared03.fact214 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact410 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h913 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h914 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic37 _ _ _ fact409 («conditional_rule.product-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact411 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h918 : Nonempty ℕ := condition224
  propLogic73 _ _ fact394 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact412 : ¬(DiscreteTopology (sp5)) :=
  have _h920 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic39 _ _ fact411 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact413 : TopologyByExample.PunctiformSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint ℕ)))
private theorem fact414 : TopologyByExample.PunctiformSpace (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared02.fact49 fact413 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact415 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic36 _ _ _ fact414 Shared03.fact211 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact416 : Countable (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared03.fact245 fact402 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact417 : TotallyDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared03.fact266 fact393 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact418 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  have _h933 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h934 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ _ fact416 fact417 Shared03.fact202 («conditional_rule.product-cds-polish-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact419 : ¬(ContractibleSpace (ℕ × OnePoint ℕ)) :=
  propLogic229 _ _ _ Shared00.fact81 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact420 : ¬(ContractibleSpace (sp5)) :=
  propLogic42 _ _ _ fact419 («conditional_rule.product-contractible» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact421 : ¬(TopologyByExample.FixedPointProperty (ℕ × OnePoint ℕ)) :=
  propLogic230 _ _ _ Shared02.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact422 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic38 _ _ _ fact421 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact423 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h946 : Nonempty ℕ := condition224
  have _h947 : Nonempty (OnePoint ℕ) := condition384
  propLogic229 _ _ _ Shared03.fact238 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact424 : ¬(CompactSpace (sp5)) :=
  have _h949 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h950 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic42 _ _ _ fact423 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact425 : ¬(LocallyCompactSpace (sp5)) :=
  have _h953 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h954 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic41 _ _ _ Shared03.fact210 («conditional_rule.product-locally-compact-factors» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact426 : ¬(SigmaCompactSpace (sp5)) :=
  have _h957 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h958 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic37 _ _ _ Shared03.fact215 («conditional_rule.product-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact427 : TopologyByExample.NowhereLocallyCompactSpace (sp5) :=
  propLogic56 _ _ _ Shared03.fact212 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact428 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic37 _ _ _ Shared03.fact207 («conditional_rule.product-has-isolated-point» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact429 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h965 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h966 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ _ fact417 Shared03.fact191 Shared03.fact208 («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact430 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact431 : TopologicalSpace.SeparableSpace (OnePoint ℕ) :=
  propLogic45 _ _ Shared03.fact279 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact432 : TopologicalSpace.SeparableSpace (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared03.fact279 fact431 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact433 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h975 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h976 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ _ fact417 fact432 Shared03.fact191 Shared03.fact193 Shared03.fact208 («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact434 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact435 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h982 : Nonempty ℕ := condition224
  have _h983 : Nonempty (OnePoint ℕ) := condition384
  propLogic230 _ _ _ Shared01.fact204 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact436 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h985 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h986 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic38 _ _ _ fact435 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact437 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic69 _ _ _ _ _ _ _ _ Shared03.fact236 Shared03.fact245 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact438 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact439 : SecondCountableTopology (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared03.fact255 fact438 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact440 : SecondCountableTopology (sp5) :=
  propLogic36 _ _ _ fact439 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact441 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h998 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h999 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic41 _ _ _ Shared03.fact197 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h1001 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h988 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact440 fact441 h1001
  exact h988
private theorem fact443 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h1003 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h1004 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic41 _ _ _ Shared03.fact196 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact444 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h1007 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h1008 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic41 _ _ _ Shared03.fact201 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact445 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h1011 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h1012 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic41 _ _ _ Shared03.fact195 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact446 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h1015 : Nonempty (ℕ × OnePoint ℕ) := condition386
  have _h1016 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := condition387
  propLogic41 _ _ _ Shared03.fact194 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact447 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
private theorem fact448 : CompactSpace (OnePoint ℕ) :=
  propLogic68 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact449 : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact448 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact450 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℕ) :=
  propLogic5 _ _ _ fact447 fact449 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint ℕ)))
private theorem fact451 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic24 _ _ _ Shared03.fact241 fact450 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact452 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic36 _ _ _ fact451 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact453 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic36 _ _ _ fact432 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact0, fact1, Shared02.fact73, fact2, fact3, Shared02.fact86, Shared02.fact82, Shared02.fact87, Shared02.fact89, Shared02.fact83, Shared02.fact66, Shared02.fact78, Shared02.fact68, fact4, fact5, Shared02.fact57, Shared02.fact72, Shared02.fact85, Shared02.fact77, Shared02.fact69, fact6, fact7, Shared02.fact62, fact8, Shared02.fact79, fact9, Shared02.fact67, Shared02.fact65, Shared02.fact64, Shared02.fact63, Shared02.fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact0) (dec_false fact1) (dec_true Shared02.fact73) (dec_false fact2) (dec_false fact3) (dec_false Shared02.fact86) (dec_false Shared02.fact82) (dec_false Shared02.fact87) (dec_false Shared02.fact89) (dec_false Shared02.fact83) (dec_false Shared02.fact66) (dec_false Shared02.fact78) (dec_false Shared02.fact68) (dec_false fact4) (dec_false fact5) (dec_false Shared02.fact57) (dec_true Shared02.fact72) (dec_true Shared02.fact85) (dec_false Shared02.fact77) (dec_false Shared02.fact69) (dec_false fact6) (dec_false fact7) (dec_false Shared02.fact62) (dec_false fact8) (dec_false Shared02.fact79) (dec_false fact9) (dec_false Shared02.fact67) (dec_false Shared02.fact65) (dec_false Shared02.fact64) (dec_true Shared02.fact63) (dec_true Shared02.fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared02.fact58, Shared02.fact84⟩, realises61⟩
-- 0010000000000000110100000000011: sum(disjoint-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨fact12, fact13, Shared01.fact371, fact14, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact15, fact24, fact25, fact26, Shared01.fact368, Shared01.fact382, Shared01.fact375, Shared01.fact363, fact27, fact28, Shared01.fact352, fact29, fact30, fact32, fact31, Shared01.fact358, Shared01.fact359, Shared01.fact355, Shared01.fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false fact12) (dec_false fact13) (dec_true Shared01.fact371) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact15) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_true Shared01.fact368) (dec_true Shared01.fact382) (dec_false Shared01.fact375) (dec_true Shared01.fact363) (dec_false fact27) (dec_false fact28) (dec_false Shared01.fact352) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact31) (dec_false Shared01.fact358) (dec_false Shared01.fact359) (dec_true Shared01.fact355) (dec_true Shared01.fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨Shared01.fact344, Shared01.fact377⟩, realises68⟩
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
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact111, fact112, Shared01.fact64, fact113, fact114, fact41, Shared01.fact76, Shared01.fact75, Shared01.fact56, Shared01.fact71, Shared01.fact61, fact115, fact86, fact116, fact117, Shared01.fact52, Shared01.fact49, Shared01.fact51, Shared01.fact69, Shared01.fact63, fact118, fact119, Shared01.fact55, fact120, Shared01.fact70, fact121, fact85, Shared01.fact60, Shared01.fact62, Shared01.fact57, Shared01.fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact111) (dec_false fact112) (dec_false Shared01.fact64) (dec_false fact113) (dec_false fact114) (dec_true fact41) (dec_true Shared01.fact76) (dec_true Shared01.fact75) (dec_true Shared01.fact56) (dec_false Shared01.fact71) (dec_false Shared01.fact61) (dec_true fact115) (dec_true fact86) (dec_false fact116) (dec_false fact117) (dec_false Shared01.fact52) (dec_false Shared01.fact49) (dec_false Shared01.fact51) (dec_false Shared01.fact69) (dec_true Shared01.fact63) (dec_false fact118) (dec_false fact119) (dec_false Shared01.fact55) (dec_false fact120) (dec_false Shared01.fact70) (dec_true fact121) (dec_true fact85) (dec_true Shared01.fact60) (dec_true Shared01.fact62) (dec_true Shared01.fact57) (dec_true Shared01.fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨Shared01.fact54, Shared01.fact72⟩, realises166⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact122, fact125, Shared02.fact348, fact126, fact130, Shared02.fact363, Shared02.fact360, Shared02.fact366, Shared02.fact331, Shared02.fact354, Shared02.fact319, Shared02.fact353, Shared02.fact326, fact131, fact132, Shared02.fact304, Shared02.fact344, Shared02.fact359, Shared02.fact351, Shared02.fact329, fact133, fact134, fact135, fact136, fact137, Shared02.fact336, Shared02.fact320, Shared02.fact317, Shared02.fact323, Shared02.fact313, Shared02.fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact122) (dec_false fact125) (dec_false Shared02.fact348) (dec_false fact126) (dec_false fact130) (dec_true Shared02.fact363) (dec_true Shared02.fact360) (dec_true Shared02.fact366) (dec_true Shared02.fact331) (dec_true Shared02.fact354) (dec_false Shared02.fact319) (dec_true Shared02.fact353) (dec_true Shared02.fact326) (dec_false fact131) (dec_false fact132) (dec_false Shared02.fact304) (dec_true Shared02.fact344) (dec_true Shared02.fact359) (dec_false Shared02.fact351) (dec_true Shared02.fact329) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true Shared02.fact336) (dec_true Shared02.fact320) (dec_true Shared02.fact317) (dec_true Shared02.fact323) (dec_true Shared02.fact313) (dec_true Shared02.fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared02.fact310, Shared02.fact356⟩, realises171⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact138, fact140, Shared02.fact347, fact141, fact142, Shared02.fact362, Shared02.fact346, Shared02.fact365, Shared02.fact330, Shared02.fact345, Shared02.fact318, Shared02.fact352, Shared02.fact325, fact143, fact144, Shared02.fact307, Shared02.fact343, Shared02.fact357, Shared01.fact194, Shared01.fact195, fact145, fact146, fact147, fact150, Shared01.fact205, Shared01.fact196, Shared02.fact305, Shared02.fact316, Shared02.fact322, Shared02.fact312, Shared02.fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact138) (dec_false fact140) (dec_false Shared02.fact347) (dec_false fact141) (dec_false fact142) (dec_true Shared02.fact362) (dec_true Shared02.fact346) (dec_true Shared02.fact365) (dec_true Shared02.fact330) (dec_true Shared02.fact345) (dec_false Shared02.fact318) (dec_true Shared02.fact352) (dec_true Shared02.fact325) (dec_false fact143) (dec_false fact144) (dec_true Shared02.fact307) (dec_true Shared02.fact343) (dec_true Shared02.fact357) (dec_false Shared01.fact194) (dec_true Shared01.fact195) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact150) (dec_false Shared01.fact205) (dec_true Shared01.fact196) (dec_true Shared02.fact305) (dec_true Shared02.fact316) (dec_true Shared02.fact322) (dec_true Shared02.fact312) (dec_true Shared02.fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared02.fact309, Shared02.fact355⟩, realises175⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact12, Shared02.fact14, Shared03.fact270, fact151, fact152, Shared03.fact284, Shared03.fact266, Shared03.fact265, Shared03.fact250, Shared03.fact263, Shared03.fact236, Shared02.fact49, Shared02.fact324, Shared00.fact81, Shared02.fact37, Shared03.fact238, Shared03.fact271, Shared03.fact281, Shared03.fact275, Shared02.fact328, Shared00.fact97, Shared00.fact74, Shared00.fact87, Shared02.fact327, Shared01.fact204, Shared00.fact102, Shared03.fact254, Shared02.fact315, Shared02.fact321, Shared03.fact246, Shared02.fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact12) (dec_false Shared02.fact14) (dec_true Shared03.fact270) (dec_false fact151) (dec_false fact152) (dec_true Shared03.fact284) (dec_true Shared03.fact266) (dec_true Shared03.fact265) (dec_true Shared03.fact250) (dec_true Shared03.fact263) (dec_true Shared03.fact236) (dec_true Shared02.fact49) (dec_true Shared02.fact324) (dec_false Shared00.fact81) (dec_false Shared02.fact37) (dec_false Shared03.fact238) (dec_true Shared03.fact271) (dec_true Shared03.fact281) (dec_false Shared03.fact275) (dec_true Shared02.fact328) (dec_true Shared00.fact97) (dec_true Shared00.fact74) (dec_true Shared00.fact87) (dec_true Shared02.fact327) (dec_false Shared01.fact204) (dec_true Shared00.fact102) (dec_true Shared03.fact254) (dec_true Shared02.fact315) (dec_true Shared02.fact321) (dec_true Shared03.fact246) (dec_true Shared02.fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared03.fact241, Shared03.fact279⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact175, fact176, fact177, fact178, fact179, fact182, fact181, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact182) (dec_false fact181) (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact187, fact188⟩, realises199⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨fact189, fact190, fact191, fact192, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact193, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact213, fact214, fact215, fact217, fact216, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact193) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact217) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨fact222, fact223⟩, realises200⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact226, fact227, fact229, fact230, fact232, fact233, fact235, fact237, fact239, fact241, fact243, fact245, fact231, fact246, fact247, fact248, fact249, fact250, fact253, fact254, fact255, fact256, fact259, fact260, fact261, fact265, fact264, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact232) (dec_true fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_false fact231) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact265) (dec_false fact264) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720928 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact270, fact271⟩, realises205⟩
-- 0000010000000001110100000000000: sum(countable-power-pseudo-arc, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) := ⟨fact272, fact273, fact274, fact275, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact276, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact298, fact299, fact300, fact301, fact302, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) = (fun i ↦ (753696 : Nat).testBit i.val) :=
  Core.mk_realises 753696 (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact276) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753696 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact304, fact305⟩, realises206⟩
-- 0000010000000000010000000000000: product(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact307, fact309, fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact327, fact329, fact330, fact331, fact332, fact321, fact333, fact334, fact336, fact337, fact340, fact341, fact342, fact343, fact344, fact326, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact307) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact321) (dec_false fact333) (dec_false fact334) (dec_false fact336) (dec_false fact337) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact326) (dec_false fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact348, fact349⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact350, fact351, fact352, fact353, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact354, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact377, fact376, fact378, fact379, fact380, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact354) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact377) (dec_false fact376) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact382, fact383⟩, realises208⟩
-- 0000010000011000001000000000000: product(discrete-naturals-times-opc-discrete-naturals, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact388, fact390, fact397, fact400, fact401, fact405, fact406, fact407, fact408, fact410, fact412, fact415, fact418, fact420, fact422, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact433, fact434, fact436, fact442, fact441, fact443, fact444, fact445, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (268320 : Nat).testBit i.val) :=
  Core.mk_realises 268320 (dec_false fact388) (dec_false fact390) (dec_false fact397) (dec_false fact400) (dec_false fact401) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact410) (dec_false fact412) (dec_true fact415) (dec_true fact418) (dec_false fact420) (dec_false fact422) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact433) (dec_false fact434) (dec_false fact436) (dec_false fact442) (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268320 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨fact452, fact453⟩, realises230⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
