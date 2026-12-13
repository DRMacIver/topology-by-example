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
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ Shared00.fact178 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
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
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared01.fact539 Shared00.fact177 h16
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
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h25 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h26 : Nonempty Bool := condition11
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact14 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact15 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic61 _ _ _ Shared00.fact178 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact16 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact17 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact196 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact18 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact192 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact199 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact193 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact22 : ¬(DiscreteTopology (sp9)) :=
  propLogic61 _ _ _ Shared00.fact176 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact23 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact188 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact24 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact25 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact26 : ¬(CompactSpace (sp9)) :=
  propLogic61 _ _ _ Shared00.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h55 : Nonempty TopologyByExample.DisjointCubes := condition10
  have _h56 : Nonempty Bool := condition11
  propLogic170 _ _ _ _ _ Shared00.fact192 Shared02.fact199 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic96 _ _ _ Shared00.fact189 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact31 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic61 _ _ _ Shared00.fact177 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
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
  have h64 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) Shared01.fact563 fact31 h67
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
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact36 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h75 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h76 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition34
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact150 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic50 _ _ _ Shared02.fact121 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact40 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact41 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ Shared02.fact162 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact42 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic48 _ _ _ fact41 Shared02.fact133 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact43 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact122 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact305 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact157 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact47 : ¬(DiscreteTopology (sp2)) :=
  propLogic51 _ _ _ Shared02.fact147 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact48 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact300 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact49 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact51 : ¬(CompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact135 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact53 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact55 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic169 _ _ _ Shared02.fact149 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h118 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h118
private theorem fact57 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h117 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h119 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition56
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 Shared02.fact285 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact58 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h124 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  have _h125 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition56
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact158 Shared02.fact130 Shared02.fact162 Shared02.fact285 Shared02.fact141 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic120 _ _ _ Shared02.fact156 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact62 : SecondCountableTopology (sp2) :=
  propLogic48 _ _ _ Shared02.fact144 Shared02.fact112 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic50 _ _ _ Shared02.fact292 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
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
  have h131 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact62 fact63 h136
  exact h131
private theorem fact65 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic48 _ _ _ Shared02.fact146 Shared02.fact288 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact66 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared02.fact148 Shared02.fact289 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared02.fact143 Shared02.fact290 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact68 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared02.fact163 Shared02.fact306 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic48 _ _ _ Shared02.fact140 Shared02.fact107 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic48 _ _ _ Shared02.fact158 Shared02.fact130 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty Circle := by
  have h150 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h150
private theorem fact72 : ¬(PreconnectedSpace (sp8)) :=
  have _h151 : Nonempty Circle := condition71
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h155 : Nonempty Circle := condition71
  have _h156 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic50 _ _ _ Shared02.fact150 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact75 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact76 : T1Space (sp8) :=
  propLogic48 _ _ _ Shared03.fact388 Shared02.fact159 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic21 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact79 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact394 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact80 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact400 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact408 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact82 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic51 _ _ _ Shared01.fact42 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact83 : ¬(DiscreteTopology (sp8)) :=
  propLogic51 _ _ _ Shared03.fact367 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact84 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact378 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact85 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic63 _ _ _ _ Shared02.fact142 Shared02.fact144 Shared02.fact159 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact86 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact87 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic48 _ _ _ Shared03.fact360 fact86 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact88 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact89 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact90 : ¬(CompactSpace (sp8)) :=
  propLogic50 _ _ _ Shared02.fact138 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact91 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic50 _ _ _ Shared02.fact135 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact92 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic50 _ _ _ Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared01.fact38 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact94 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic110 _ _ _ Shared02.fact149 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nontrivial Circle := by
  have h201 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h201
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h202 : Nontrivial Circle := condition95
  have _h203 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact13 Shared02.fact162 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h208 : Nontrivial Circle := condition95
  have _h209 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact345 Shared02.fact158 Shared01.fact13 Shared02.fact162 Shared02.fact141 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic120 _ _ _ Shared01.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact101 : SecondCountableTopology (sp8) :=
  propLogic48 _ _ _ Shared03.fact346 Shared02.fact144 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact102 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic51 _ _ _ Shared03.fact356 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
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
  have h215 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact101 fact102 h220
  exact h215
private theorem fact104 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact342 Shared02.fact146 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact105 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact343 Shared02.fact148 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact106 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact348 Shared02.fact143 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact403 Shared02.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact338 Shared02.fact140 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact109 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact345 Shared02.fact158 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact110 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ Shared02.fact138 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact111 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic42 _ _ _ Shared02.fact142 fact110 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact113 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact115 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic3 _ _ Shared02.fact162 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact116 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact117 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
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
    have h253 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic63 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) Shared02.fact142 Shared02.fact144 Shared02.fact159 h254
    exact h253
private theorem fact122 : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic42 _ _ _ Shared02.fact366 Shared02.fact323 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact123 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic7 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact124 : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ fact123 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic16 _ _ _ Shared02.fact360 fact124 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact126 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic16 _ _ _ Shared02.fact360 fact124 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact127 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ Shared02.fact311 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact128 : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic48 _ _ _ fact127 Shared02.fact42 («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact129 : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic36 _ _ _ _ fact128 Shared02.fact360 Shared02.fact308 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact130 : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact131 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic35 _ _ _ Shared02.fact324 Shared02.fact308 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact132 : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact322 Shared02.fact332 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact133 : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact134 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic207 _ _ _ _ _ _ _ Shared02.fact336 Shared02.fact24 Shared02.fact356 Shared02.fact322 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact135 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact136 : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared01.fact140 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact137 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic42 _ _ _ Shared02.fact357 Shared02.fact322 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) := by
  have h288 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) → (LocallyPathConnectedSpace (OnePoint (ℕ))) := by
    clear * -
    let X : Type _ := OnePoint (ℕ)
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (OnePoint (ℕ)))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (OnePoint (ℕ)))
  have h287 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) := propLogic9 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (LocallyPathConnectedSpace (OnePoint (ℕ))) (TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) Shared01.fact126 Shared02.fact350 h288
  exact h287
private theorem fact139 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic7 _ _ Shared02.fact322 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact140 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic218 _ _ _ _ Shared02.fact311 Shared01.fact148 fact139 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact141 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact142 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact144 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic105 _ _ _ Shared02.fact356 Shared02.fact322 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact145 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic219 _ _ _ Shared01.fact99 Shared02.fact322 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact147 : TopologyByExample.AlmostDiscreteSpace (OnePoint (ℕ)) :=
  propLogic220 _ _ _ Shared02.fact3 Shared02.fact0 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact148 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint (ℕ)) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint (ℕ))))
private theorem fact149 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic16 _ _ _ fact148 fact139 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h312 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h312
private theorem fact151 : ¬(PreconnectedSpace (sp1)) :=
  have _h313 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition150
  have _h314 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact152 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h317 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition150
  have _h318 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact153 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact154 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact155 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact156 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact15 fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact157 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact158 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact160 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact161 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact162 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact163 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic58 _ _ _ Shared00.fact17 fact86 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact164 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact165 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact166 : ¬(CompactSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact167 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact135 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact168 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact169 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact170 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic62 _ _ _ Shared02.fact149 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h357 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h357
private theorem fact172 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h358 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition171
  have _h359 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared02.fact162 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact174 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h364 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition171
  have _h365 : Nonempty TopologyByExample.DiscreteRationalExtension := condition33
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact158 Shared00.fact8 Shared02.fact162 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact175 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact176 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact156 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact177 : SecondCountableTopology (sp1) :=
  propLogic58 _ _ _ Shared00.fact9 Shared02.fact144 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact178 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h376 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h371 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact177 fact178 h376
  exact h371
private theorem fact180 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact18 Shared02.fact146 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact181 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact19 Shared02.fact148 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact182 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact20 Shared02.fact143 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact183 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact36 Shared02.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact7 Shared02.fact140 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact185 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact10 Shared02.fact158 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact186 : ¬(PreconnectedSpace (sp3)) :=
  have _h390 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition150
  have _h391 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact187 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h394 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition150
  have _h395 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact188 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact189 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact190 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic57 _ _ _ Shared00.fact178 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact191 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact192 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic57 _ _ _ Shared00.fact196 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact193 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact194 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact197 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact198 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact199 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact201 : ¬(CompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared00.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact202 : LocallyCompactSpace (sp3) :=
  propLogic58 _ _ _ Shared00.fact11 Shared01.fact554 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact203 : SigmaCompactSpace (sp3) :=
  propLogic58 _ _ _ Shared00.fact14 Shared01.fact566 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic64 _ _ _ Shared00.fact24 Shared01.fact541 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact206 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h434 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition150
  have _h435 : Nonempty TopologyByExample.DisjointCubes := condition10
  propLogic138 _ _ _ Shared00.fact12 Shared01.fact556 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact207 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact208 : SecondCountableTopology (sp3) :=
  propLogic58 _ _ _ Shared00.fact9 Shared01.fact539 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact209 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact33 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic109 _ _ _ fact208 fact209 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic97 _ _ _ Shared00.fact189 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact213 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h452 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h449 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact208 fact213 h452
  exact h449
private theorem fact215 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact548 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact216 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact547 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact217 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic58 _ _ _ Shared00.fact20 Shared01.fact544 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact218 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic58 _ _ _ Shared00.fact36 Shared01.fact572 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic58 _ _ _ Shared00.fact7 Shared01.fact537 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact220 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic58 _ _ _ Shared00.fact10 Shared01.fact540 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition221 : Nonempty ℕ := by
  have h467 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h467
  have h466 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h467
    exact (inferInstance))
  exact h466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h469 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h469
private theorem fact223 : ¬(PreconnectedSpace (sp7)) :=
  have _h468 : Nonempty ℕ := condition221
  have _h470 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact224 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h473 : Nonempty ℕ := condition221
  have _h474 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact225 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic221 _ _ _ Shared02.fact286 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact226 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic50 _ _ _ fact225 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact227 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact228 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic50 _ _ _ Shared02.fact123 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact230 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact60 Shared02.fact134 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TotallyDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ Shared02.fact122 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic50 _ _ _ fact231 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ Shared02.fact305 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact234 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic50 _ _ _ fact233 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : ¬(ZeroDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ Shared02.fact307 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic50 _ _ _ fact235 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic20 _ _ Shared02.fact298 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact238 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic50 _ _ _ fact237 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic20 _ _ Shared02.fact298 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(DiscreteTopology (sp7)) :=
  propLogic50 _ _ _ fact239 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(TopologyByExample.PunctiformSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic10 _ _ _ Shared02.fact104 fact231 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic50 _ _ _ fact241 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact244 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact245 : ¬(CompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact4 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : LocallyCompactSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact344 Shared02.fact128 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : SigmaCompactSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact364 Shared02.fact132 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic29 _ _ Shared02.fact103 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h526 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  propLogic14 _ _ fact248 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic50 _ _ _ fact249 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic169 _ _ _ Shared02.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h532 : Nonempty ℕ := condition221
  have _h533 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  propLogic222 _ _ _ Shared02.fact343 fact225 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact254 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ Shared02.fact285 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic2 _ _ _ _ _ _ Shared02.fact108 Shared02.fact131 fact254 Shared02.fact128 fact225 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic223 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact55 Shared02.fact131 Shared02.fact3 Shared02.fact125 fact255 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact258 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : SecondCountableTopology (sp7) :=
  propLogic48 _ _ _ Shared02.fact24 Shared02.fact113 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic224 _ _ _ Shared02.fact122 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic50 _ _ _ fact260 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h554 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h547 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact259 fact261 h554
  exact h547
private theorem fact263 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact120 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact119 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact115 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact114 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact7 Shared02.fact108 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact55 Shared02.fact131 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(PreconnectedSpace (sp6)) :=
  have _h568 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h569 : Nonempty Bool := condition11
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h572 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h573 : Nonempty Bool := condition11
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact271 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact225 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact273 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic61 _ _ _ Shared02.fact123 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact275 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic58 _ _ _ Shared02.fact134 Shared02.fact209 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact276 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact231 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact277 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic61 _ _ _ fact233 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact235 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ fact237 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact280 : ¬(DiscreteTopology (sp6)) :=
  propLogic61 _ _ _ fact239 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic61 _ _ _ fact241 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact282 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact283 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact284 : CompactSpace (sp6) :=
  propLogic58 _ _ _ Shared02.fact104 Shared03.fact303 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact285 : LocallyCompactSpace (sp6) :=
  propLogic58 _ _ _ Shared02.fact128 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact286 : SigmaCompactSpace (sp6) :=
  propLogic58 _ _ _ Shared02.fact132 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact287 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact249 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact288 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic62 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h612 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h613 : Nonempty Bool := condition11
  propLogic138 _ _ _ fact225 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact290 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact291 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic104 _ _ _ _ _ _ _ _ _ _ Shared02.fact131 Shared03.fact328 Shared02.fact125 Shared03.fact306 fact255 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic96 _ _ _ Shared02.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := by
  have h625 : (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) → (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) → (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space))
  have h624 : ¬(∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) := propLogic12 (PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (∃ o : LinearOrder (ℕ → TopologyByExample.PseudoArcConstruction.Space), @OrderTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) _ o.toPreorder) (LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) fact254 fact225 h625
  exact h624
private theorem fact295 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ Shared02.fact104 Shared03.fact303 fact294 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic61 _ _ _ fact260 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact297 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact120 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact298 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact119 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact299 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact115 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact300 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact114 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic58 _ _ _ Shared02.fact108 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact302 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic58 _ _ _ Shared02.fact131 Shared03.fact328 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty TopologyByExample.MetricFan := by
  have h643 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h643
private theorem fact304 : ¬(PreconnectedSpace (sp4)) :=
  have _h642 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h644 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic57 _ _ _ Shared02.fact226 («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact305 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ Shared02.fact299 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h649 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h650 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic61 _ _ _ fact305 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h653 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h654 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic61 _ _ _ fact225 («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : ¬(TopologyByExample.BiconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic20 _ _ Shared02.fact298 («conditional_rule.countable-power-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  have _h659 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h660 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ fact308 («conditional_rule.product-biconnected-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ Shared02.fact284 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact311 : ¬(TopologyByExample.HasDispersionPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic24 _ _ _ fact310 («conditional_rule.countable-power-has-dispersion-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact312 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic96 _ _ _ fact311 («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact134 Shared02.fact254 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact314 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h671 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h672 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic61 _ _ _ fact231 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h675 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h676 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic61 _ _ _ fact233 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h679 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h680 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic61 _ _ _ fact235 («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h683 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h684 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic61 _ _ _ fact237 («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : ¬(DiscreteTopology (sp4)) :=
  have _h687 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic84 _ _ fact239 («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h690 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h691 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ fact241 («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h694 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h695 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ Shared02.fact123 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(ContractibleSpace (sp4)) :=
  propLogic61 _ _ _ fact321 («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic97 _ _ _ Shared02.fact239 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : ¬(CompactSpace (sp4)) :=
  have _h704 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h705 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic57 _ _ _ Shared02.fact219 («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : ¬(LocallyCompactSpace (sp4)) :=
  have _h708 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h709 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic97 _ _ _ Shared02.fact213 («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : SigmaCompactSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact132 Shared02.fact252 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic64 _ _ _ fact249 Shared02.fact245 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic61 _ _ _ Shared02.fact125 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h719 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h720 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic57 _ _ _ Shared02.fact218 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic121 _ _ _ fact329 fact327 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
private theorem fact331 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact332 : SecondCountableTopology (sp4) :=
  propLogic60 _ _ _ Shared02.fact113 Shared02.fact234 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : T2Space (sp4) :=
  propLogic60 _ _ _ Shared02.fact117 Shared02.fact235 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic98 _ _ _ _ _ fact326 fact332 fact333 fact325 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact335 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact331 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact336 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h734 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h735 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ Shared02.fact129 («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h738 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h739 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic147 _ _ _ _ _ Shared02.fact104 fact294 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h742 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h743 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ fact260 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h746 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h747 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ Shared02.fact120 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h750 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h751 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ Shared02.fact119 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h754 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h755 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ Shared02.fact115 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h758 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h759 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic96 _ _ _ Shared02.fact114 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact108 Shared02.fact222 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact131 Shared02.fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : ¬(PreconnectedSpace (sp5)) :=
  have _h766 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h767 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h770 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h771 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact347 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact225 («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact349 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic61 _ _ _ Shared02.fact123 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact351 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact134 Shared02.fact254 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact352 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact231 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic61 _ _ _ fact233 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ fact235 («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic61 _ _ _ fact237 («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : ¬(DiscreteTopology (sp5)) :=
  propLogic61 _ _ _ fact239 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic61 _ _ _ fact241 («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact346 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact359 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact345 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact360 : ¬(CompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact219 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact213 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : SigmaCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact132 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact363 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic61 _ _ _ fact249 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic62 _ _ _ Shared02.fact241 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact365 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h810 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition222
  have _h811 : Nonempty TopologyByExample.MetricFan := condition303
  propLogic170 _ _ _ _ _ fact231 Shared02.fact247 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact367 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic148 _ _ _ _ _ _ _ Shared02.fact113 Shared02.fact234 Shared02.fact220 Shared02.fact232 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact369 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic96 _ _ _ Shared02.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : SecondCountableTopology (sp5) :=
  propLogic58 _ _ _ Shared02.fact113 Shared02.fact234 («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic61 _ _ _ fact260 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h826 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h821 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact370 fact371 h826
  exact h821
private theorem fact373 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact120 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact374 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact119 («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact115 («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact114 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact108 Shared02.fact222 («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact131 Shared02.fact251 («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition379 : Nonempty (ℕ → Bool) := by
  have h842 : Nonempty (ℕ → Bool) := inferInstance
  exact h842
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h843 : Nonempty (ℕ → Bool) := condition379
  let : Nonempty (ℕ → Bool) := h843
  have h844 : Nonempty ℕ := condition221
  let : Nonempty ℕ := h844
  have h841 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition381 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h845 : Nonempty ((ℕ → Bool) × (ℕ)) := condition380
  let : Nonempty ((ℕ → Bool) × (ℕ)) := h845
  have h840 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition382 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
  have h848 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition150
  let : Nonempty TopologyByExample.SineInsertionConstruction.Space := h848
  have h847 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h847
private theorem fact383 : ¬(PreconnectedSpace (sp0)) :=
  have _h846 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition381
  have _h849 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition382
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact384 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h852 : Nonempty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition381
  have _h853 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := condition382
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact385 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact391 («conditional_rule.sum-locally-connected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact386 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact387 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic50 _ _ _ Shared00.fact383 («conditional_rule.sum-has-countable-dispersion-set» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact388 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact389 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact401 Shared00.fact407 («conditional_rule.sum-totally-path-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact390 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact404 («conditional_rule.sum-totally-disconnected» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact391 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact408 («conditional_rule.sum-totally-separated» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact392 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact410 («conditional_rule.sum-zero-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact393 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact397 («conditional_rule.sum-scattered» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact394 : ¬(DiscreteTopology (sp0)) :=
  propLogic50 _ _ _ Shared00.fact377 («conditional_rule.sum-discrete» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact395 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact394 («conditional_rule.sum-punctiform» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact396 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact384 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact397 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact383 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact398 : ¬(CompactSpace (sp0)) :=
  propLogic51 _ _ _ Shared02.fact378 («conditional_rule.sum-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact399 : LocallyCompactSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact389 Shared00.fact390 («conditional_rule.sum-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact400 : SigmaCompactSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact398 Shared00.fact403 («conditional_rule.sum-sigma-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact401 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact392 («conditional_rule.sum-nowhere-locally-compact» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact402 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic54 _ _ _ Shared02.fact386 Shared00.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact403 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact393 («conditional_rule.sum-open-orbits» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact404 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp0)))
private theorem fact405 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact406 : SecondCountableTopology (sp0) :=
  propLogic48 _ _ _ Shared02.fact392 Shared00.fact398 («conditional_rule.sum-second-countable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact407 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic109 _ _ _ fact406 fact403 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact408 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact409 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic56 _ _ _ Shared00.fact396 («conditional_rule.sum-not-rigid-clauses» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact410 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic50 _ _ _ Shared00.fact378 («conditional_rule.sum-embeddable-in-real-line» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h908 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h905 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact406 fact410 h908
  exact h905
private theorem fact412 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact376 («conditional_rule.sum-dim-at-most-one» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact413 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact379 («conditional_rule.sum-finite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact414 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact369 («conditional_rule.sum-countable-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact415 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact409 («conditional_rule.sum-weakly-infinite-dimensional» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact416 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact381 Shared00.fact361 («conditional_rule.sum-completely-metrizable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact417 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic48 _ _ _ Shared02.fact395 Shared00.fact401 («conditional_rule.sum-separable» (X := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact0, fact1, Shared01.fact556, fact2, fact3, Shared00.fact196, Shared00.fact192, Shared00.fact197, Shared00.fact199, Shared00.fact193, Shared00.fact176, Shared00.fact188, Shared00.fact178, fact4, fact5, Shared00.fact167, Shared01.fact554, Shared01.fact566, Shared01.fact561, Shared01.fact541, fact6, fact7, Shared01.fact542, fact8, Shared00.fact189, fact9, Shared00.fact177, Shared01.fact548, Shared01.fact547, Shared01.fact544, Shared01.fact572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact0) (dec_false fact1) (dec_true Shared01.fact556) (dec_false fact2) (dec_false fact3) (dec_false Shared00.fact196) (dec_false Shared00.fact192) (dec_false Shared00.fact197) (dec_false Shared00.fact199) (dec_false Shared00.fact193) (dec_false Shared00.fact176) (dec_false Shared00.fact188) (dec_false Shared00.fact178) (dec_false fact4) (dec_false fact5) (dec_false Shared00.fact167) (dec_true Shared01.fact554) (dec_true Shared01.fact566) (dec_false Shared01.fact561) (dec_false Shared01.fact541) (dec_false fact6) (dec_false fact7) (dec_false Shared01.fact542) (dec_false fact8) (dec_false Shared00.fact189) (dec_false fact9) (dec_false Shared00.fact177) (dec_false Shared01.fact548) (dec_false Shared01.fact547) (dec_true Shared01.fact544) (dec_true Shared01.fact572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared01.fact537, Shared01.fact540⟩, realises61⟩
-- 0010000000000000110100000000011: sum(disjoint-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨fact12, fact13, Shared01.fact558, fact14, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact15, fact24, fact25, fact26, Shared01.fact555, Shared01.fact568, Shared01.fact562, Shared01.fact553, fact27, fact28, Shared01.fact543, fact29, fact30, fact32, fact31, Shared01.fact549, Shared01.fact550, Shared01.fact546, Shared01.fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false fact12) (dec_false fact13) (dec_true Shared01.fact558) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact15) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_true Shared01.fact555) (dec_true Shared01.fact568) (dec_false Shared01.fact562) (dec_true Shared01.fact553) (dec_false fact27) (dec_false fact28) (dec_false Shared01.fact543) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact31) (dec_false Shared01.fact549) (dec_false Shared01.fact550) (dec_true Shared01.fact546) (dec_true Shared01.fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨Shared01.fact538, Shared01.fact564⟩, realises68⟩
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
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact111, fact112, Shared02.fact150, fact113, fact114, fact41, Shared02.fact162, Shared02.fact161, Shared02.fact142, Shared02.fact157, Shared02.fact147, fact115, fact86, fact116, fact117, Shared02.fact138, Shared02.fact135, Shared02.fact137, Shared02.fact155, Shared02.fact149, fact118, fact119, Shared02.fact141, fact120, Shared02.fact156, fact121, fact85, Shared02.fact146, Shared02.fact148, Shared02.fact143, Shared02.fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact111) (dec_false fact112) (dec_false Shared02.fact150) (dec_false fact113) (dec_false fact114) (dec_true fact41) (dec_true Shared02.fact162) (dec_true Shared02.fact161) (dec_true Shared02.fact142) (dec_false Shared02.fact157) (dec_false Shared02.fact147) (dec_true fact115) (dec_true fact86) (dec_false fact116) (dec_false fact117) (dec_false Shared02.fact138) (dec_false Shared02.fact135) (dec_false Shared02.fact137) (dec_false Shared02.fact155) (dec_true Shared02.fact149) (dec_false fact118) (dec_false fact119) (dec_false Shared02.fact141) (dec_false fact120) (dec_false Shared02.fact156) (dec_true fact121) (dec_true fact85) (dec_true Shared02.fact146) (dec_true Shared02.fact148) (dec_true Shared02.fact143) (dec_true Shared02.fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨Shared02.fact140, Shared02.fact158⟩, realises166⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact122, fact125, Shared02.fact352, fact126, fact129, Shared02.fact367, Shared02.fact366, Shared02.fact370, Shared02.fact335, Shared02.fact360, Shared02.fact323, Shared02.fact359, Shared02.fact330, fact130, fact131, Shared02.fact308, Shared02.fact348, Shared02.fact365, Shared02.fact355, Shared02.fact333, fact132, fact133, fact134, fact135, fact136, Shared02.fact340, Shared02.fact324, Shared02.fact321, Shared02.fact327, Shared02.fact317, Shared02.fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact122) (dec_false fact125) (dec_false Shared02.fact352) (dec_false fact126) (dec_false fact129) (dec_true Shared02.fact367) (dec_true Shared02.fact366) (dec_true Shared02.fact370) (dec_true Shared02.fact335) (dec_true Shared02.fact360) (dec_false Shared02.fact323) (dec_true Shared02.fact359) (dec_true Shared02.fact330) (dec_false fact130) (dec_false fact131) (dec_false Shared02.fact308) (dec_true Shared02.fact348) (dec_true Shared02.fact365) (dec_false Shared02.fact355) (dec_true Shared02.fact333) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true Shared02.fact340) (dec_true Shared02.fact324) (dec_true Shared02.fact321) (dec_true Shared02.fact327) (dec_true Shared02.fact317) (dec_true Shared02.fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared02.fact314, Shared02.fact362⟩, realises171⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact137, fact138, Shared02.fact351, fact140, fact141, Shared02.fact349, Shared02.fact357, Shared02.fact369, Shared02.fact334, Shared02.fact356, Shared02.fact322, Shared02.fact358, Shared02.fact329, fact142, fact143, Shared02.fact311, Shared02.fact347, Shared02.fact363, Shared01.fact134, Shared01.fact125, fact144, fact145, fact146, fact149, Shared01.fact141, Shared01.fact126, Shared02.fact309, Shared02.fact320, Shared02.fact326, Shared02.fact316, Shared02.fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact137) (dec_false fact138) (dec_false Shared02.fact351) (dec_false fact140) (dec_false fact141) (dec_true Shared02.fact349) (dec_true Shared02.fact357) (dec_true Shared02.fact369) (dec_true Shared02.fact334) (dec_true Shared02.fact356) (dec_false Shared02.fact322) (dec_true Shared02.fact358) (dec_true Shared02.fact329) (dec_false fact142) (dec_false fact143) (dec_true Shared02.fact311) (dec_true Shared02.fact347) (dec_true Shared02.fact363) (dec_false Shared01.fact134) (dec_true Shared01.fact125) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact149) (dec_false Shared01.fact141) (dec_true Shared01.fact126) (dec_true Shared02.fact309) (dec_true Shared02.fact320) (dec_true Shared02.fact326) (dec_true Shared02.fact316) (dec_true Shared02.fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared02.fact313, Shared02.fact361⟩, realises175⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared02.fact13, Shared02.fact15, Shared02.fact343, Shared00.fact118, Shared02.fact43, Shared02.fact60, Shared02.fact39, Shared02.fact38, Shared02.fact20, Shared02.fact36, Shared02.fact3, Shared02.fact50, Shared02.fact328, Shared00.fact123, Shared02.fact34, Shared02.fact4, Shared02.fact344, Shared02.fact364, Shared02.fact354, Shared02.fact332, Shared00.fact143, Shared00.fact119, Shared00.fact129, Shared02.fact331, Shared01.fact140, Shared00.fact147, Shared02.fact23, Shared02.fact319, Shared02.fact325, Shared02.fact315, Shared02.fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared02.fact13) (dec_false Shared02.fact15) (dec_true Shared02.fact343) (dec_false Shared00.fact118) (dec_false Shared02.fact43) (dec_true Shared02.fact60) (dec_true Shared02.fact39) (dec_true Shared02.fact38) (dec_true Shared02.fact20) (dec_true Shared02.fact36) (dec_true Shared02.fact3) (dec_true Shared02.fact50) (dec_true Shared02.fact328) (dec_false Shared00.fact123) (dec_false Shared02.fact34) (dec_false Shared02.fact4) (dec_true Shared02.fact344) (dec_true Shared02.fact364) (dec_false Shared02.fact354) (dec_true Shared02.fact332) (dec_true Shared00.fact143) (dec_true Shared00.fact119) (dec_true Shared00.fact129) (dec_true Shared02.fact331) (dec_false Shared01.fact140) (dec_true Shared00.fact147) (dec_true Shared02.fact23) (dec_true Shared02.fact319) (dec_true Shared02.fact325) (dec_true Shared02.fact315) (dec_true Shared02.fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared02.fact7, Shared02.fact55⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact172, fact173, fact174, fact175, fact176, fact179, fact178, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact179) (dec_false fact178) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact184, fact185⟩, realises199⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨fact186, fact187, fact188, fact189, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact190, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact210, fact211, fact212, fact214, fact213, fact215, fact216, fact217, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact190) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_true fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨fact219, fact220⟩, realises200⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact223, fact224, fact226, fact227, fact229, fact230, fact232, fact234, fact236, fact238, fact240, fact242, fact228, fact243, fact244, fact245, fact246, fact247, fact250, fact251, fact252, fact253, fact256, fact257, fact258, fact262, fact261, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false fact223) (dec_false fact224) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_true fact230) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact228) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact247) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact262) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720928 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact267, fact268⟩, realises205⟩
-- 0000010000000001110100000000000: sum(countable-power-pseudo-arc, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) := ⟨fact269, fact270, fact271, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact273, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) = (fun i ↦ (753696 : Nat).testBit i.val) :=
  Core.mk_realises 753696 (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact273) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753696 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact301, fact302⟩, realises206⟩
-- 0000010000000000010000000000000: product(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact304, fact306, fact307, fact309, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact330, fact331, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact309) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact330) (dec_false fact331) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact343, fact344⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact345, fact346, fact347, fact348, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact349, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact372, fact371, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact349) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact372) (dec_false fact371) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact377, fact378⟩, realises208⟩
-- 0000010000000000110000000000000: sum(sum(product(cantor-set, discrete-naturals), pseudo-arc), sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (¬(PreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (LocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) := ⟨fact383, fact384, fact385, fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact387, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact404, fact405, fact407, fact408, fact409, fact411, fact410, fact412, fact413, fact414, fact415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (196640 : Nat).testBit i.val) :=
  Core.mk_realises 196640 (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact387) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact404) (dec_false fact405) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact411) (dec_false fact410) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196640 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨fact416, fact417⟩, realises209⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
