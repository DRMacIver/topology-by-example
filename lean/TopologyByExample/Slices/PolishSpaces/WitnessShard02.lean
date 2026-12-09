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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp1 := (TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp2 := (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp3 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp4 := (ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp5 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp7 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp8 := (TopologyByExample.CombSpace) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp3)) :=
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3
  have h4 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h4
  have _h2 : Nonempty (sp6) := inferInstance
  have _h5 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h9 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h9
  have h10 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h10
  have _h8 : Nonempty (sp6) := inferInstance
  have _h11 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic97 _ _ _ Shared00.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ Shared00.fact240 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ Shared00.fact235 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic97 _ _ _ Shared00.fact242 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic97 _ _ _ Shared00.fact248 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact11 : ¬(DiscreteTopology (sp3)) :=
  propLogic99 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic97 _ _ _ Shared00.fact226 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact13 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact15 : ¬(CompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact17 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact16 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact18 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact19 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic49 _ _ _ Shared02.fact101 Shared03.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic97 _ _ _ fact19 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic98 _ _ _ Shared00.fact213 Shared02.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h55 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h55
  have h56 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h56
  have _h54 : Nonempty (sp6) := inferInstance
  have _h57 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic142 _ _ _ _ _ Shared00.fact235 Shared02.fact41 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic143 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 Shared02.fact18 Shared00.fact221 Shared02.fact21 Shared00.fact181 («conditional_rule.sum-lc-nlc-symmetry» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact27 : SecondCountableTopology (sp3) :=
  propLogic96 _ _ _ Shared00.fact230 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic97 _ _ _ Shared00.fact199 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h72 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h67 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact27 fact28 h72
  exact h67
private theorem fact30 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic96 _ _ _ Shared00.fact194 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact31 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared00.fact200 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact32 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared00.fact191 Shared02.fact23 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact33 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared00.fact243 Shared02.fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic96 _ _ _ Shared00.fact157 Shared02.fact5 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic96 _ _ _ Shared00.fact232 Shared02.fact18 («conditional_rule.sum-separable» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact36 : ¬(PreconnectedSpace (sp2)) :=
  have h88 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h88
  have h89 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h89
  have h87 : Nonempty (sp6) := inferInstance
  let : Nonempty (sp6) := h87
  have _h86 : Nonempty (sp3) := inferInstance
  have h91 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h91
  have _h90 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h91
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact37 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h96 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h96
  have h97 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h97
  have h95 : Nonempty (sp6) := inferInstance
  let : Nonempty (sp6) := h95
  have _h94 : Nonempty (sp3) := inferInstance
  have h99 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h99
  have _h98 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h99
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact38 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact36 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact40 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic97 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact42 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact6 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact43 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact7 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact44 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic97 _ _ _ fact8 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact9 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic97 _ _ _ fact10 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact47 : ¬(DiscreteTopology (sp2)) :=
  propLogic97 _ _ _ fact11 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic97 _ _ _ fact12 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact49 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact37 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact51 : ¬(CompactSpace (sp2)) :=
  propLogic97 _ _ _ fact15 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact52 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic97 _ _ _ fact16 («conditional_rule.sum-weakly-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact53 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact52 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact54 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic97 _ _ _ fact18 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact55 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact56 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact57 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h142 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h142
  have h143 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h143
  have h141 : Nonempty (sp6) := inferInstance
  let : Nonempty (sp6) := h141
  have _h140 : Nonempty (sp3) := inferInstance
  have h145 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h145
  have _h144 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h145
    exact (inferInstance))
  propLogic113 _ _ _ fact2 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ fact35 Shared02.fact110 fact21 Shared02.fact55 fact24 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp3)) (Y := (Bool)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact58 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact62 : SecondCountableTopology (sp2) :=
  propLogic96 _ _ _ fact27 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (Bool)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic97 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h160 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h155 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact62 fact63 h160
  exact h155
private theorem fact65 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic96 _ _ _ fact30 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact66 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic96 _ _ _ fact31 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact67 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic96 _ _ _ fact32 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact68 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic96 _ _ _ fact33 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic96 _ _ _ fact34 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic96 _ _ _ fact35 Shared02.fact110 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact71 : ¬(PreconnectedSpace (sp5)) :=
  have h175 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h175
  have h176 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h176
  have _h174 : Nonempty (sp6) := inferInstance
  have h178 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h178
  have _h177 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h178
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (ℕ)))
private theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h182 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h182
  have h183 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h183
  have _h181 : Nonempty (sp6) := inferInstance
  have h185 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h185
  have _h184 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h185
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (ℕ)))
private theorem fact73 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact224 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (ℕ)))
private theorem fact74 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact71 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact75 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic97 _ _ _ Shared00.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (ℕ)))
private theorem fact76 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact240 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (ℕ)))
private theorem fact78 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact235 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (ℕ)))
private theorem fact79 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact242 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (ℕ)))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact248 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact229 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (ℕ)))
private theorem fact82 : ¬(DiscreteTopology (sp5)) :=
  propLogic97 _ _ _ Shared00.fact197 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (ℕ)))
private theorem fact83 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic97 _ _ _ Shared00.fact226 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (ℕ)))
private theorem fact84 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact72 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact85 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact71 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact86 : ¬(CompactSpace (sp5)) :=
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact87 : RegularSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact227 Shared03.fact403 («conditional_rule.sum-regular» (X := (sp6)) (Y := (ℕ)))
private theorem fact88 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact244 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact89 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact90 : SigmaCompactSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact234 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic99 _ _ _ Shared03.fact393 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact92 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic108 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (ℕ)))
private theorem fact93 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h229 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h229
  have h230 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h230
  have _h228 : Nonempty (sp6) := inferInstance
  have h232 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h232
  have _h231 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h232
    exact (inferInstance))
  propLogic113 _ _ _ Shared00.fact224 Shared01.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp6)) (Y := (ℕ)))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact93 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 Shared03.fact362 Shared00.fact213 Shared03.fact347 Shared00.fact181 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp6)) (Y := (ℕ)))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact94 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact97 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic112 _ _ _ Shared01.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (ℕ)))
private theorem fact98 : SecondCountableTopology (sp5) :=
  propLogic96 _ _ _ Shared00.fact230 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (sp6)) (Y := (ℕ)))
private theorem fact99 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic97 _ _ _ Shared00.fact199 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h247 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h242 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact98 fact99 h247
  exact h242
private theorem fact101 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact194 Shared03.fact374 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (ℕ)))
private theorem fact102 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact200 Shared03.fact379 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact103 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact191 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact104 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact243 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact105 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact157 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (ℕ)))
private theorem fact106 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic96 _ _ _ Shared00.fact232 Shared03.fact362 («conditional_rule.sum-separable» (X := (sp6)) (Y := (ℕ)))
private theorem fact107 : ¬(PreconnectedSpace (sp6)) :=
  have _h261 : Nonempty (ℕ → Bool) := inferInstance
  have _h262 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic36 _ _ _ Shared02.fact67 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h265 : Nonempty (ℕ → Bool) := inferInstance
  have _h266 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic36 _ _ _ Shared02.fact69 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic138 _ _ _ Shared02.fact112 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact111 : ¬(ContractibleSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact70 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic51 _ _ _ Shared02.fact91 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h277 : Nonempty (ℕ → Bool) := inferInstance
  have _h278 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact113 Shared03.fact11 Shared03.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact113 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact115 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact114 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h285 : Nonempty (ℕ → Bool) := inferInstance
  have _h286 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ Shared02.fact108 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact117 : ¬(PreconnectedSpace (sp7)) :=
  have _h289 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h290 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h293 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h294 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact119 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact120 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic14 _ _ fact117 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact121 : T1Space (sp7) :=
  propLogic96 _ _ _ Shared03.fact19 Shared02.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact122 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic39 _ _ _ fact121 fact122 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact124 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact125 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact127 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(DiscreteTopology (sp7)) :=
  propLogic99 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact129 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact130 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic96 _ _ _ Shared03.fact20 Shared02.fact42 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact131 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact118 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact132 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact117 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact133 : ¬(CompactSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact134 : ¬(WeaklyLocallyCompactSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact135 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic14 _ _ fact134 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact136 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic99 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact137 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic97 _ _ _ Shared03.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic98 _ _ _ Shared03.fact28 Shared02.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h337 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h338 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic142 _ _ _ _ _ Shared03.fact35 Shared02.fact41 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact139 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact141 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic143 _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared02.fact18 Shared03.fact32 Shared02.fact21 Shared03.fact16 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact142 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact140 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact143 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic112 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact144 : SecondCountableTopology (sp7) :=
  propLogic96 _ _ _ Shared03.fact14 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic97 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h353 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h348 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact144 fact145 h353
  exact h348
private theorem fact147 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact21 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact148 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact22 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact149 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact23 Shared02.fact23 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact150 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact42 Shared02.fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact7 Shared02.fact5 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact152 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic96 _ _ _ Shared03.fact39 Shared02.fact18 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact153 : ¬(PreconnectedSpace (sp8)) :=
  have _h367 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h369 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h369
  have _h368 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h369
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact154 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h372 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h374 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h374
  have _h373 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h374
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact155 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact156 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic14 _ _ fact153 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact157 : T1Space (sp8) :=
  propLogic96 _ _ _ Shared03.fact19 Shared03.fact388 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact158 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact159 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic39 _ _ _ fact157 fact158 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact160 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact164 : ¬(DiscreteTopology (sp8)) :=
  propLogic97 _ _ _ Shared03.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact165 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact166 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic96 _ _ _ Shared03.fact20 Shared03.fact382 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact167 : ¬(ContractibleSpace (sp8)) :=
  propLogic14 _ _ fact154 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact168 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact169 : ¬(CompactSpace (sp8)) :=
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact170 : RegularSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact4 Shared03.fact403 («conditional_rule.sum-regular» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact171 : WeaklyLocallyCompactSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact6 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact172 : LocallyCompactSpace (sp8) :=
  propLogic1 _ _ _ fact170 fact171 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp8)))
private theorem fact173 : SigmaCompactSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact17 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact174 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic97 _ _ _ Shared03.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact175 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic108 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact176 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h419 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h421 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h421
  have _h420 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h421
    exact (inferInstance))
  propLogic113 _ _ _ Shared03.fact24 Shared01.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact177 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic14 _ _ fact176 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared03.fact362 Shared03.fact28 Shared03.fact347 Shared03.fact16 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic14 _ _ fact177 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact180 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic126 _ _ _ Shared03.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact181 : SecondCountableTopology (sp8) :=
  propLogic96 _ _ _ Shared03.fact14 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact182 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic97 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h436 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h431 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact181 fact182 h436
  exact h431
private theorem fact184 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact21 Shared03.fact374 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact185 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact22 Shared03.fact379 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact186 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact23 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact187 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact42 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact188 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact7 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact189 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic96 _ _ _ Shared03.fact39 Shared03.fact362 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact190 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
private theorem fact191 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact192 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
private theorem fact193 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact190 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
private theorem fact196 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact195 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact197 : ¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact196 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact198 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.metrizable_closure
private theorem fact199 : T2Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact200 : T1Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact201 : T0Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact202 : ¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic20 _ _ _ fact201 fact197 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic19 _ _ _ fact200 fact196 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact204 : ¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact192 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact205 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact195 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact206 : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.compact_closure
private theorem fact207 : CountablyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact208 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact209 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic4 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact210 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder := TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h481 : (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h474 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic26 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact209 fact210 h481
    exact h474
private theorem fact212 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact213 : ¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact191 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact214 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact215 : RegularSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact216 : WeaklyLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact217 : LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic1 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact218 : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact219 : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
private theorem fact220 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic48 _ _ fact219 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic11 _ _ _ fact219 fact204 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact222 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact221 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact223 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic18 _ _ _ _ fact206 fact211 fact196 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact224 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic14 _ _ fact222 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact225 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic79 _ _ _ fact211 fact205 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)) (h2 := h2))
private theorem fact226 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact227 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact228 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h515 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h514 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) fact210 h515
    exact h514
private theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic12 _ _ _ _ fact209 fact229 fact228 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic1 _ _ _ fact198 fact216 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact232 : TopologicalSpace.SeparableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact233 : ¬(PreconnectedSpace (sp4)) :=
  have _h522 : Nonempty (ℕ → ℝ) := inferInstance
  have h524 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h524
  have _h523 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact234 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h527 : Nonempty (ℕ → ℝ) := inferInstance
  have h529 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h529
  have _h528 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact235 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact174 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact236 : LocallyConnectedSpace (sp4) :=
  propLogic55 _ _ _ Shared03.fact297 fact235 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact237 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact233 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact238 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic36 _ _ _ Shared03.fact291 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact239 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact238 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact194 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic41 _ _ _ fact240 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact242 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact220 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact243 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic41 _ _ _ fact242 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact244 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact224 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact245 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic41 _ _ _ fact244 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact246 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact230 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic41 _ _ _ fact246 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact248 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared01.fact351 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic41 _ _ _ fact248 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact250 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact193 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact251 : ¬(DiscreteTopology (sp4)) :=
  propLogic41 _ _ _ fact250 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact252 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact219 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic41 _ _ _ fact252 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact254 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact234 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact255 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact256 : ¬(CompactSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact257 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact295 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact258 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact257 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact259 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact304 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact260 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic148 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ fact260 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact262 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic149 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact263 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic56 _ _ _ fact262 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic150 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact289 fact262 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact266 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact208 Shared02.fact110 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact267 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact156 Shared02.fact93 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
private theorem fact268 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact131 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact269 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic1 _ _ _ fact267 fact268 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact270 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact271 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ _ Shared03.fact303 fact266 Shared03.fact292 fact269 fact270 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact272 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact273 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic33 _ _ _ fact273 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact275 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact148 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact276 : SecondCountableTopology (sp4) :=
  propLogic55 _ _ _ Shared03.fact283 fact275 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact277 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic36 _ _ _ Shared03.fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h616 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h609 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact276 fact277 h616
  exact h609
private theorem fact279 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact280 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact281 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact282 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact132 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact284 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic55 _ _ _ Shared03.fact278 fact283 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact285 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic55 _ _ _ Shared03.fact303 fact266 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact286 : ¬(PreconnectedSpace (sp0)) :=
  have h633 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h633
  have _h632 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  have _h634 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact287 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h638 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h638
  have _h637 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  have _h639 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact288 : LocallyConnectedSpace (sp0) :=
  propLogic96 _ _ _ fact235 Shared03.fact178 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact289 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact286 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact290 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic99 _ _ _ Shared02.fact281 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact291 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact292 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic97 _ _ _ fact240 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact293 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic97 _ _ _ fact242 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact294 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic97 _ _ _ fact244 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic97 _ _ _ fact246 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic97 _ _ _ fact248 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact297 : ¬(DiscreteTopology (sp0)) :=
  propLogic97 _ _ _ fact250 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact298 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic97 _ _ _ fact252 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact299 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact287 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact300 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact286 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact301 : ¬(CompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact302 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared03.fact137 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact303 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact302 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact304 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact346 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact305 : SigmaCompactSpace (sp0) :=
  propLogic96 _ _ _ fact304 Shared03.fact203 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact306 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic97 _ _ _ fact260 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact307 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic153 _ _ _ fact262 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact308 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ fact262 Shared02.fact277 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact308 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact310 : SecondCountableTopology (sp0) :=
  propLogic96 _ _ _ fact275 Shared03.fact206 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact311 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact180 Shared02.fact76 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
private theorem fact312 : T2Space (sp0) :=
  propLogic96 _ _ _ fact311 Shared03.fact215 («conditional_rule.sum-t2» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact313 : BaireSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact323 Shared02.fact122 («conditional_rule.sum-baire» (X := (unitInterval)) (Y := (Bool)))
private theorem fact314 : BaireSpace (sp0) :=
  propLogic96 _ _ _ fact313 Shared02.fact267 («conditional_rule.sum-baire» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact315 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic95 _ _ _ _ _ _ fact305 fact310 fact312 fact314 fact303 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact309 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact317 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic126 _ _ _ fact273 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact318 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic99 _ _ _ Shared02.fact278 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h704 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h701 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact310 fact318 h704
  exact h701
private theorem fact320 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact276 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact321 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact337 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact322 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic96 _ _ _ fact321 Shared02.fact279 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact323 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact333 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact324 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic96 _ _ _ fact323 Shared02.fact275 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact325 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact359 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact326 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic96 _ _ _ fact325 Shared02.fact301 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic96 _ _ _ fact283 Shared03.fact134 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact328 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic96 _ _ _ fact266 Shared03.fact205 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact329 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h724 : Nonempty unitInterval := inferInstance
  have h726 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h726
  have _h725 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h726
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact330 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h729 : Nonempty unitInterval := inferInstance
  have h731 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h731
  have _h730 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h731
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact331 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic14 _ _ fact329 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact332 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact213 Shared02.fact77 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic39 _ _ _ fact332 fact240 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact334 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact338 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact335 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic14 _ _ fact330 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact336 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact337 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared03.fact130 Shared02.fact61 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h748 : Nonempty unitInterval := inferInstance
  have h750 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h750
  have _h749 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h750
    exact (inferInstance))
  propLogic135 _ _ _ _ _ Shared03.fact220 Shared02.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact339 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic14 _ _ fact338 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact340 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic14 _ _ fact339 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h757 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h756 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic155 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact130 Shared02.fact61 Shared01.fact326 Shared02.fact132 h757
    exact h756
private theorem fact342 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact332 Shared02.fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact343 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic146 _ _ _ Shared01.fact334 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
private theorem fact344 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem fact345 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact346 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact348 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact349 : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact350 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact351 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic19 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact352 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact351 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact353 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact350 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact354 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact353 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact355 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact345 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact356 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic17 _ _ _ fact344 fact355 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ _ fact348 fact356 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact358 : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact346 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact359 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact350 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact360 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem fact361 : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact345 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact362 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact363 : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem fact364 : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact365 : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact366 : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic1 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact367 : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact368 : BaireSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact369 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic16 _ _ _ _ _ fact349 fact368 fact367 fact362 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact370 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact371 : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact358 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact372 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact344 fact370 fact371 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact373 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem fact374 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact373 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact375 : LindelofSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact376 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic24 _ _ _ fact348 fact375 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact377 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic80 _ _ _ _ _ _ fact347 fact376 fact344 fact366 fact346 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact378 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic14 _ _ fact374 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact379 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h815 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h814 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) fact344 fact346 h815
  exact h814
private theorem fact381 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact382 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic3 _ _ _ _ _ fact367 fact364 fact370 fact360 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact383 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact384 : CountablyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact385 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact386 : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic4 _ _ _ fact384 fact385 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact387 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic5 _ _ _ _ fact383 fact386 fact364 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact388 : PerfectlyNormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact389 : CompletelyNormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact388 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact390 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic12 _ _ _ _ fact386 fact389 fact387 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact391 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared00.fact55 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact392 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared00.fact68 Shared03.fact316 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact393 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h839 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h840 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ Shared00.fact57 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact394 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic125 _ _ _ Shared00.fact61 Shared03.fact324 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact395 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact394 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact396 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h847 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h848 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ Shared00.fact76 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact397 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h851 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h852 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ Shared00.fact69 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact398 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h855 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h856 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ Shared00.fact77 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact399 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h859 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h860 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ Shared00.fact78 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact400 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h863 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h864 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ Shared00.fact72 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact401 : ¬(DiscreteTopology (sp1)) :=
  have _h867 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic32 _ _ Shared00.fact58 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact402 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h870 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h871 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic126 _ _ _ Shared00.fact70 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact403 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h874 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h875 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact51 Shared00.fact60 Shared00.fact62 Shared03.fact343 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact404 : ContractibleSpace (sp1) :=
  propLogic96 _ _ _ Shared00.fact56 Shared03.fact315 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact405 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic112 _ _ _ Shared03.fact323 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact406 : ¬(CompactSpace (sp1)) :=
  have _h882 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h883 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic99 _ _ _ Shared03.fact311 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact407 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h887 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h888 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic99 _ _ _ Shared03.fact345 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact408 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact407 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact409 : ¬(SigmaCompactSpace (sp1)) :=
  have _h892 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h893 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic99 _ _ _ Shared03.fact310 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact410 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic98 _ _ _ Shared00.fact67 Shared03.fact338 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact411 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic97 _ _ _ Shared00.fact62 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact412 : T2Space (sp1) :=
  propLogic1 _ _ _ Shared00.fact59 Shared03.fact342 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact413 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic128 _ _ _ _ fact412 fact408 fact410 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact414 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact413 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact415 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ Shared00.fact74 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact416 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ Shared00.fact53 Shared03.fact308 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact417 : BaireSpace (sp1) :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact418 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact391 fact415 fact417 fact413 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact419 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact414 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact420 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h916 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h917 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic126 _ _ _ Shared00.fact71 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact421 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h920 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h921 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic129 _ _ _ _ _ Shared00.fact47 Shared00.fact65 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact422 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h924 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h925 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic125 _ _ _ Shared00.fact76 Shared03.fact339 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact423 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h928 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h929 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact331 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact424 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h932 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h933 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact330 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact425 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h936 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h937 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact328 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact426 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h940 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h941 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact327 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact427 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ Shared00.fact75 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
-- 0000000000000000000000000001111: sum(product(cantor-set, comb-space), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) := ⟨fact0, fact1, fact2, fact3, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact4, fact13, fact14, fact15, fact17, fact18, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29, fact28, fact30, fact31, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  Core.mk_realises 2013265920 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact4) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact28) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_true fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact34, fact35⟩, realises3⟩
-- 0000000000000000000100000001111: sum(sum(product(cantor-set, comb-space), baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(PreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact36, fact37, fact38, fact39, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact40, fact49, fact50, fact51, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact63, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  Core.mk_realises 2013790208 (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact40) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact64) (dec_false fact63) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact69, fact70⟩, realises10⟩
-- 0000000000000000110100000001111: sum(product(cantor-set, comb-space), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) := ⟨fact71, fact72, fact73, fact74, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact75, fact84, fact85, fact86, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact100, fact99, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  Core.mk_realises 2013986816 (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact75) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact99) (dec_true fact101) (dec_true fact102) (dec_true fact103) (dec_true fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), inferInstance, ⟨fact105, fact106⟩, realises33⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact107, fact108, Shared00.fact224, fact109, fact110, Shared00.fact240, Shared00.fact235, Shared00.fact242, Shared00.fact248, Shared00.fact229, Shared00.fact197, Shared00.fact226, Shared00.fact212, fact111, fact112, Shared00.fact150, Shared00.fact221, Shared00.fact234, fact19, Shared00.fact213, fact113, fact114, Shared00.fact181, fact115, fact116, Shared00.fact215, Shared00.fact199, Shared00.fact194, Shared00.fact200, Shared00.fact191, Shared00.fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact107) (dec_false fact108) (dec_false Shared00.fact224) (dec_false fact109) (dec_false fact110) (dec_false Shared00.fact240) (dec_false Shared00.fact235) (dec_false Shared00.fact242) (dec_false Shared00.fact248) (dec_false Shared00.fact229) (dec_false Shared00.fact197) (dec_false Shared00.fact226) (dec_false Shared00.fact212) (dec_false fact111) (dec_false fact112) (dec_true Shared00.fact150) (dec_true Shared00.fact221) (dec_true Shared00.fact234) (dec_false fact19) (dec_false Shared00.fact213) (dec_false fact113) (dec_false fact114) (dec_false Shared00.fact181) (dec_false fact115) (dec_false fact116) (dec_false Shared00.fact215) (dec_false Shared00.fact199) (dec_true Shared00.fact194) (dec_true Shared00.fact200) (dec_true Shared00.fact191) (dec_true Shared00.fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨Shared00.fact157, Shared00.fact232⟩, realises39⟩
-- 0000000000001000000000000001111: sum(comb-space, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) := ⟨fact117, fact118, fact119, fact120, fact123, fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact146, fact145, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  Core.mk_realises 2013270016 (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact123) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact146) (dec_false fact145) (dec_true fact147) (dec_true fact148) (dec_true fact149) (dec_true fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact151, fact152⟩, realises49⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨fact153, fact154, fact155, fact156, fact159, fact158, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact183, fact182, fact184, fact185, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact159) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact183) (dec_false fact182) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨fact188, fact189⟩, realises60⟩
-- 0000000000001001110100000111111: closure-fourteen-set-example
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := ⟨fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact202, fact203, fact204, fact205, fact212, fact213, fact214, fact206, fact217, fact218, fact220, fact219, fact221, fact222, fact223, fact224, fact225, fact210, fact211, fact226, fact227, fact228, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (TopologyByExample.ClosureComplementSubsets.ClosureSpace) = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  Core.mk_realises 2114686976 (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_true fact206) (dec_true fact217) (dec_true fact218) (dec_false fact220) (dec_true fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact210) (dec_true fact211) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosureComplementSubsets.ClosureSpace), inferInstance, ⟨fact231, fact232⟩, realises66⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨fact233, fact234, fact236, fact237, fact239, fact241, fact243, fact245, fact247, fact249, fact251, fact253, fact238, fact254, fact255, fact256, fact258, fact259, fact261, fact263, fact264, fact265, fact271, fact272, fact274, fact278, fact277, fact279, fact280, fact281, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false fact233) (dec_false fact234) (dec_true fact236) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_false fact253) (dec_false fact238) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact258) (dec_false fact259) (dec_false fact261) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_false fact278) (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact284, fact285⟩, realises105⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact286, fact287, fact288, fact289, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact290, fact299, fact300, fact301, fact303, fact305, fact306, fact307, fact308, fact309, fact315, fact316, fact317, fact319, fact318, fact320, fact322, fact324, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact290) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact303) (dec_true fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_false fact318) (dec_false fact320) (dec_true fact322) (dec_true fact324) (dec_true fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact327, fact328⟩, realises114⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact329, fact330, fact235, fact331, fact333, fact240, fact242, fact244, fact246, fact248, fact250, fact252, fact334, fact335, fact336, fact337, fact269, fact304, fact260, fact262, fact338, fact339, fact270, fact340, fact273, fact341, fact342, fact343, fact321, fact323, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact329) (dec_false fact330) (dec_true fact235) (dec_false fact331) (dec_false fact333) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact248) (dec_false fact250) (dec_false fact252) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact269) (dec_true fact304) (dec_false fact260) (dec_true fact262) (dec_false fact338) (dec_false fact339) (dec_false fact270) (dec_false fact340) (dec_false fact273) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact321) (dec_true fact323) (dec_true fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact283, fact266⟩, realises146⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨fact344, fact345, fact346, fact351, fact352, fact350, fact353, fact354, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact366, fact367, fact369, fact372, fact373, fact374, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact387, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact351) (dec_false fact352) (dec_false fact350) (dec_false fact353) (dec_false fact354) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_true fact366) (dec_true fact367) (dec_false fact369) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_true fact387) (dec_true fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact347, fact376⟩, realises158⟩
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact408, fact409, fact410, fact411, fact413, fact414, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact413) (dec_false fact414) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact416, fact427⟩, realises161⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
