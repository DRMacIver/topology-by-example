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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp1 := (OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp3 := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev sp4 := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev sp5 := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev sp6 := (TopologyByExample.RigidDendrite) × (ℕ)
private noncomputable abbrev sp7 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp0)) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  have h3 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h4
    exact (inferInstance))
  let : Nonempty ℕ := h3
  have _h2 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h5 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h10 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h10
  have h9 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h10
    exact (inferInstance))
  let : Nonempty ℕ := h9
  have _h8 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h11 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic97 _ _ _ Shared03.fact392 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic99 _ _ _ Shared00.fact325 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact341 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact335 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact342 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact344 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact339 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact11 : ¬(DiscreteTopology (sp0)) :=
  propLogic99 _ _ _ Shared00.fact324 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact336 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact13 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact15 : ¬(CompactSpace (sp0)) :=
  propLogic97 _ _ _ Shared03.fact350 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact16 : RegularSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact404 Shared00.fact308 («conditional_rule.sum-regular» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact17 : WeaklyLocallyCompactSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact426 Shared00.fact311 («conditional_rule.sum-weakly-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact18 : LocallyCompactSpace (sp0) :=
  propLogic1 _ _ _ fact16 fact17 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp0)))
private theorem fact19 : SigmaCompactSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact416 Shared00.fact333 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact334 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact21 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic153 _ _ _ Shared03.fact387 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h56 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h56
  have h55 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h56
    exact (inferInstance))
  let : Nonempty ℕ := h55
  have _h54 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h57 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  propLogic185 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact417 Shared00.fact316 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic172 _ _ _ _ _ _ _ Shared03.fact411 Shared00.fact320 Shared03.fact405 Shared03.fact378 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic112 _ _ _ Shared00.fact338 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact27 : SecondCountableTopology (sp0) :=
  propLogic96 _ _ _ Shared03.fact411 Shared00.fact320 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic99 _ _ _ Shared00.fact326 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h72 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h67 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact27 fact28 h72
  exact h67
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic99 _ _ _ Shared00.fact322 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact31 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact381 Shared00.fact318 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact32 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact373 Shared00.fact321 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact33 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact425 Shared00.fact343 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact369 Shared00.fact312 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic96 _ _ _ Shared03.fact413 Shared00.fact340 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact36 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared00.fact332 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact37 : T1Space (sp1) :=
  propLogic96 _ _ _ Shared03.fact389 fact36 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact38 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic153 _ _ _ Shared01.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact39 : ¬(DiscreteTopology (sp1)) :=
  propLogic97 _ _ _ Shared03.fact377 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact40 : ¬(Subsingleton (sp1)) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact41 : ¬(PreconnectedSpace (sp1)) :=
  propLogic197 _ _ _ _ fact37 fact38 fact40 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp1)))
private theorem fact42 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact43 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact391 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact341 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact45 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic39 _ _ _ fact37 fact44 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact46 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ Shared00.fact325 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact47 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact48 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact335 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact49 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact342 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact344 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact339 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact336 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact53 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact42 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact55 : CompactSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact351 Shared00.fact305 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact56 : RegularSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact402 Shared00.fact308 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact57 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact366 Shared00.fact311 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact58 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact59 : SigmaCompactSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact414 Shared00.fact333 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact60 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared01.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact63 Shared00.fact324 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact61 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic172 _ _ _ _ _ _ _ Shared03.fact409 Shared00.fact320 Shared03.fact359 Shared03.fact377 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact62 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic126 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact66 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact351 Shared00.fact305 Shared00.fact329 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact67 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ Shared00.fact326 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact68 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic99 _ _ _ Shared00.fact322 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact69 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact380 Shared00.fact318 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact70 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact372 Shared00.fact321 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact71 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact424 Shared00.fact343 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact72 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact367 Shared00.fact312 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact73 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact412 Shared00.fact340 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact74 : ¬(PreconnectedSpace (sp2)) :=
  have _h162 : Nonempty (ℕ → Bool) := inferInstance
  have _h163 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact75 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h166 : Nonempty (ℕ → Bool) := inferInstance
  have _h167 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact76 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact74 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact78 : T1Space (sp2) :=
  propLogic55 _ _ _ Shared02.fact78 Shared01.fact222 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact241 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact80 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic39 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact81 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact240 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact82 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact242 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact83 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact233 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact85 : ¬(DiscreteTopology (sp2)) :=
  propLogic36 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact86 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact237 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact87 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic55 _ _ _ Shared02.fact92 Shared01.fact229 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact88 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact75 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact90 : CompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact62 Shared01.fact209 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact91 : RegularSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact94 Shared01.fact228 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact92 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact95 Shared01.fact239 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact93 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact94 : SigmaCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact100 Shared01.fact227 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact95 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact96 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ Shared01.fact215 Shared01.fact222 Shared01.fact225 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic49 _ _ _ Shared02.fact84 fact96 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h214 : Nonempty (ℕ → Bool) := inferInstance
  have _h215 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact113 Shared01.fact215 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact98 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h220 : Nonempty (ℕ → Bool) := inferInstance
  have _h221 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact111 Shared01.fact223 Shared02.fact113 Shared01.fact215 Shared01.fact226 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact102 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact103 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic215 _ _ _ _ _ Shared02.fact62 Shared01.fact209 Shared01.fact219 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic41 _ _ _ Shared01.fact218 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact105 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact88 Shared01.fact230 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact106 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact89 Shared01.fact231 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact107 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact87 Shared01.fact232 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact108 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact120 Shared01.fact243 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact109 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact57 Shared01.fact210 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact110 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact111 Shared01.fact223 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact111 : ¬(PreconnectedSpace (sp3)) :=
  have _h244 : Nonempty Unit := inferInstance
  have _h245 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h248 : Nonempty Unit := inferInstance
  have _h249 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact113 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact114 : LocallyConnectedSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact94 fact113 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact115 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact111 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact116 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact117 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic41 _ _ _ fact116 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact118 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact117 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact119 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact120 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact122 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h266 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact123 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic20 _ _ _ fact120 fact122 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact124 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ fact123 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact125 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact126 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ fact125 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact127 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic41 _ _ _ fact127 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact129 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact130 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact131 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact132 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact133 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ _ fact130 fact132 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact134 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact135 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact136 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact116 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact137 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic81 _ _ _ _ fact133 fact135 fact136 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact139 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact140 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact116 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact141 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic54 _ _ _ _ _ fact129 fact134 fact139 fact140 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic41 _ _ _ fact141 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact143 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact144 : ¬(DiscreteTopology (sp3)) :=
  propLogic41 _ _ _ fact143 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic18 _ _ _ _ fact129 fact134 fact125 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact146 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic41 _ _ _ fact145 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact147 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact148 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact149 : CompactSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact80 fact129 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact150 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact151 : RegularSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact99 fact150 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact152 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact153 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact107 fact152 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact154 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact151 fact153 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact155 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact156 : SigmaCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact102 fact155 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact157 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared01.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact158 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic157 _ _ _ Shared01.fact93 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact159 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact160 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact161 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h337 : Nonempty Unit := inferInstance
  have _h338 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 fact160 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact162 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact161 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact163 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact164 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact165 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic53 _ _ _ _ _ fact164 fact135 fact163 fact122 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact166 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h347 : Nonempty Unit := inferInstance
  have _h348 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact101 fact163 Shared01.fact105 fact160 fact165 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact162 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact168 : TopologyByExample.RigidSpace (sp3) :=
  have _h353 : Nonempty Unit := inferInstance
  have _h354 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 fact160 Shared01.fact97 fact164 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h358 : (SecondCountableTopology TopologyByExample.RigidHilbertCube) → (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidHilbertCube := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
  have h357 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact133 fact136 h358
  exact h357
private theorem fact170 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic215 _ _ _ _ _ Shared01.fact80 fact129 fact169 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact171 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic41 _ _ _ fact136 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact172 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact173 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact174 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact175 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic84 _ _ _ _ fact133 fact173 fact174 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact176 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic85 _ _ _ _ fact133 fact150 fact175 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact177 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact176 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact178 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic41 _ _ _ fact177 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact179 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact176 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact180 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact175 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact181 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact174 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact131 fact152 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact83 fact182 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact184 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact101 fact163 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact185 : ¬(PreconnectedSpace (sp6)) :=
  have _h387 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h389 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h389
  have _h388 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h389
    exact (inferInstance))
  propLogic99 _ _ _ Shared02.fact11 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact186 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h392 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h394 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h394
  have _h393 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h394
    exact (inferInstance))
  propLogic99 _ _ _ Shared02.fact13 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact187 : LocallyConnectedSpace (sp6) :=
  propLogic1 _ _ _ Shared01.fact235 Shared01.fact28 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact188 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic125 _ _ _ Shared01.fact225 Shared02.fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact189 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact190 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h403 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h405 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h405
  have _h404 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h405
    exact (inferInstance))
  propLogic97 _ _ _ Shared01.fact241 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact191 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h408 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h410 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h410
  have _h409 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h410
    exact (inferInstance))
  propLogic97 _ _ _ Shared01.fact240 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact192 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h413 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h415 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h415
  have _h414 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h415
    exact (inferInstance))
  propLogic97 _ _ _ Shared01.fact242 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h418 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h420 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h420
  have _h419 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h420
    exact (inferInstance))
  propLogic97 _ _ _ Shared01.fact233 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact194 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h423 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h425 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h425
  have _h424 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h425
    exact (inferInstance))
  propLogic97 _ _ _ Shared01.fact238 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact195 : ¬(DiscreteTopology (sp6)) :=
  have h429 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h429
  have _h428 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h429
    exact (inferInstance))
  propLogic32 _ _ Shared01.fact234 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact196 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h432 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h434 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h434
  have _h433 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h434
    exact (inferInstance))
  propLogic126 _ _ _ Shared01.fact237 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact197 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h437 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h439 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h439
  have _h438 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h439
    exact (inferInstance))
  propLogic136 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact229 Shared03.fact361 Shared03.fact399 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact198 : ¬(ContractibleSpace (sp6)) :=
  propLogic99 _ _ _ Shared01.fact12 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact199 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic112 _ _ _ Shared02.fact35 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact200 : ¬(CompactSpace (sp6)) :=
  have _h446 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h448 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h448
  have _h447 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h448
    exact (inferInstance))
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.product-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact201 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ _ Shared01.fact228 Shared01.fact239 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact202 : LocallyCompactSpace (sp6) :=
  propLogic1 _ _ _ fact201 Shared01.fact29 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact203 : SigmaCompactSpace (sp6) :=
  propLogic1 _ _ _ Shared01.fact227 Shared03.fact415 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact204 : BaireSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared01.fact210 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidDendrite)))
private theorem fact205 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  propLogic16 _ _ _ _ _ Shared01.fact216 fact204 Shared01.fact227 fact205 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidDendrite)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic98 _ _ _ fact206 Shared03.fact393 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic97 _ _ _ fact96 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ _ Shared01.fact221 Shared01.fact225 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact210 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h467 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h469 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h469
  have _h468 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h469
    exact (inferInstance))
  propLogic233 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 fact209 Shared03.fact399 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact210 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h474 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h476 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h476
  have _h475 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h476
    exact (inferInstance))
  propLogic234 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 Shared01.fact217 fact209 Shared03.fact399 Shared03.fact362 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact213 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact211 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact214 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h481 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h483 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h483
  have _h482 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h483
    exact (inferInstance))
  propLogic112 _ _ _ Shared01.fact37 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact215 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h486 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h488 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h488
  have _h487 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h488
    exact (inferInstance))
  propLogic129 _ _ _ _ _ Shared01.fact209 Shared01.fact219 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact216 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h491 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h493 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h493
  have _h492 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h493
    exact (inferInstance))
  propLogic126 _ _ _ Shared01.fact218 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact217 : RegularSpace (sp6) :=
  propLogic1 _ _ _ Shared01.fact228 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact218 : T1Space (sp6) :=
  propLogic1 _ _ _ Shared01.fact222 Shared03.fact388 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact219 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic3 _ _ _ _ _ fact203 fact217 fact218 fact197 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact220 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact221 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic1 _ _ _ Shared01.fact232 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact222 : SecondCountableTopology (sp6) :=
  propLogic1 _ _ _ Shared01.fact217 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact223 : CompletelyNormalSpace (sp6) :=
  have h510 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h510
  have _h509 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h510
    exact (inferInstance))
  propLogic42 _ _ _ Shared03.fact347 Shared01.fact213 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact224 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic12 _ _ _ _ fact222 fact223 fact221 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact225 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic1 _ _ _ Shared01.fact210 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact226 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic1 _ _ _ Shared01.fact223 Shared03.fact362 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact227 : ¬(PreconnectedSpace (sp7)) :=
  have _h518 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h520 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h520
  have _h519 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h520
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact228 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h523 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h525 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h525
  have _h524 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h525
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact229 : LocallyConnectedSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact235 Shared01.fact28 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic14 _ _ fact227 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact231 : T1Space (sp7) :=
  propLogic96 _ _ _ Shared01.fact222 Shared03.fact388 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact232 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact241 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact233 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic39 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact234 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact240 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact235 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact242 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact238 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact238 : ¬(DiscreteTopology (sp7)) :=
  propLogic97 _ _ _ Shared01.fact234 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact239 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic97 _ _ _ Shared01.fact237 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact240 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic96 _ _ _ Shared01.fact229 Shared03.fact382 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact241 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact228 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact242 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact243 : ¬(CompactSpace (sp7)) :=
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact244 : RegularSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact228 Shared03.fact403 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact245 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact239 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact246 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact247 : SigmaCompactSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact227 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact248 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic99 _ _ _ Shared03.fact393 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact249 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic108 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact250 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h570 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h572 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h572
  have _h571 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h572
    exact (inferInstance))
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 Shared03.fact399 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact251 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact250 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact252 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h577 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h579 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h579
  have _h578 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h579
    exact (inferInstance))
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact223 Shared03.fact362 Shared01.fact215 Shared03.fact399 Shared01.fact226 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact253 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact251 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact254 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic112 _ _ _ Shared01.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact255 : SecondCountableTopology (sp7) :=
  propLogic96 _ _ _ Shared01.fact217 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact256 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic97 _ _ _ Shared01.fact218 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h590 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h585 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact255 fact256 h590
  exact h585
private theorem fact258 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact230 Shared03.fact374 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact259 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact231 Shared03.fact379 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact260 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact232 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact261 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact243 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact210 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact263 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic96 _ _ _ Shared01.fact223 Shared03.fact362 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact264 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h605 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h605
  have _h604 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h605
    exact (inferInstance))
  have _h606 : Nonempty unitInterval := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact265 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h610 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h610
  have _h609 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h610
    exact (inferInstance))
  have _h611 : Nonempty unitInterval := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact266 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact28 Shared03.fact174 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact267 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact264 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact268 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact388 Shared03.fact213 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact269 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared03.fact194 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact270 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic39 _ _ _ fact268 fact269 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact271 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared03.fact220 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact272 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared03.fact224 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact273 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared03.fact230 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact274 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared01.fact351 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact275 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared03.fact193 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact276 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic130 _ _ _ Shared03.fact219 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact277 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact382 Shared01.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact278 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact265 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact279 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic7 _ _ fact264 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact280 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic229 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact281 : RegularSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact403 Shared03.fact156 («conditional_rule.sum-regular» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact282 : WeaklyLocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact354 Shared03.fact131 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact283 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic1 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ ⊕ unitInterval)))
private theorem fact284 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact415 Shared01.fact346 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact285 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic229 _ _ _ Shared03.fact393 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact286 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic235 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact287 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have h657 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h657
  have _h656 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h657
    exact (inferInstance))
  have _h658 : Nonempty unitInterval := inferInstance
  propLogic156 _ _ _ _ _ Shared03.fact399 Shared03.fact220 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact288 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact287 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact289 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic236 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact362 Shared03.fact208 Shared03.fact347 Shared01.fact342 Shared03.fact192 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact290 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact288 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact291 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic231 _ _ _ Shared01.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact292 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact293 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact370 Shared01.fact332 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact294 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact374 Shared01.fact334 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact295 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact379 Shared01.fact337 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact296 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact371 Shared01.fact333 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact297 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact423 Shared01.fact359 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact298 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact368 Shared03.fact132 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact299 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared03.fact362 Shared03.fact208 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact300 : ¬(PreconnectedSpace (sp4)) :=
  have _h683 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h685 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h685
  have _h684 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h685
    exact (inferInstance))
  propLogic41 _ _ _ Shared02.fact66 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact301 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h688 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h690 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h690
  have _h689 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h690
    exact (inferInstance))
  propLogic41 _ _ _ Shared02.fact68 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact302 : LocallyConnectedSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact235 Shared02.fact134 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic138 _ _ _ Shared01.fact225 Shared02.fact65 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact304 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact303 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact305 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h699 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h701 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h701
  have _h700 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h701
    exact (inferInstance))
  propLogic36 _ _ _ Shared01.fact241 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact306 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h704 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h706 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h706
  have _h705 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h706
    exact (inferInstance))
  propLogic36 _ _ _ Shared01.fact240 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact307 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h709 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h711 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h711
  have _h710 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h711
    exact (inferInstance))
  propLogic36 _ _ _ Shared01.fact242 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact308 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h714 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h716 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h716
  have _h715 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h716
    exact (inferInstance))
  propLogic36 _ _ _ Shared01.fact233 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact309 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h719 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h721 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h721
  have _h720 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h721
    exact (inferInstance))
  propLogic36 _ _ _ Shared01.fact238 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact310 : ¬(DiscreteTopology (sp4)) :=
  have h725 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h725
  have _h724 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h725
    exact (inferInstance))
  propLogic32 _ _ Shared01.fact234 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h728 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h730 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h730
  have _h729 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h730
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact237 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact312 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  have _h733 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h735 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h735
  have _h734 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h735
    exact (inferInstance))
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact229 Shared02.fact126 Shared02.fact105 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact313 : ¬(ContractibleSpace (sp4)) :=
  propLogic41 _ _ _ Shared02.fact125 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic33 _ _ _ Shared02.fact90 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact315 : CompactSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact209 Shared02.fact61 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact316 : LocallyCompactSpace (sp4) :=
  propLogic26 _ _ _ fact201 Shared02.fact133 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact317 : SigmaCompactSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact227 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic49 _ _ _ fact206 Shared02.fact135 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact319 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic36 _ _ _ fact96 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h752 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h754 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h754
  have _h753 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h754
    exact (inferInstance))
  propLogic173 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 fact209 Shared02.fact105 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact320 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h759 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h761 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h761
  have _h760 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h761
    exact (inferInstance))
  propLogic167 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 Shared01.fact217 fact209 Shared02.fact105 Shared02.fact110 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact321 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h766 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h768 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h768
  have _h767 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h768
    exact (inferInstance))
  propLogic33 _ _ _ Shared02.fact136 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact325 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h771 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h773 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h773
  have _h772 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h773
    exact (inferInstance))
  propLogic140 _ _ _ _ _ Shared01.fact209 Shared01.fact219 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h776 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h778 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h778
  have _h777 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h778
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact218 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact327 : RegularSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact228 Shared02.fact93 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact328 : T1Space (sp4) :=
  propLogic26 _ _ _ Shared01.fact222 Shared02.fact77 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact329 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic3 _ _ _ _ _ fact317 fact327 fact328 fact312 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact330 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp4)))
private theorem fact331 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact232 Shared02.fact127 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact332 : SecondCountableTopology (sp4) :=
  propLogic26 _ _ _ Shared01.fact217 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact333 : CompletelyNormalSpace (sp4) :=
  have h795 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h795
  have _h794 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h795
    exact (inferInstance))
  propLogic42 _ _ _ Shared02.fact55 Shared01.fact213 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact334 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact332 fact333 fact331 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact335 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact210 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact336 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic26 _ _ _ Shared01.fact223 Shared02.fact110 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact337 : ¬(PreconnectedSpace (sp5)) :=
  have _h803 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h805 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h805
  have _h804 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h805
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h808 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h810 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h810
  have _h809 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h810
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact339 : LocallyConnectedSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact235 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact340 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact337 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact341 : T1Space (sp5) :=
  propLogic55 _ _ _ Shared01.fact222 Shared02.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact342 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact241 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact343 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic39 _ _ _ fact341 fact342 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact344 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact240 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact345 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact242 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact346 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact347 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact238 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact348 : ¬(DiscreteTopology (sp5)) :=
  propLogic36 _ _ _ Shared01.fact234 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact349 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic36 _ _ _ Shared01.fact237 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact350 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic55 _ _ _ Shared01.fact229 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact351 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact338 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact352 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact337 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact353 : CompactSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact209 Shared02.fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact354 : RegularSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact228 Shared02.fact93 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact355 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact239 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact356 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact357 : SigmaCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact227 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact358 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact359 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact360 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h855 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h857 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h857
  have _h856 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h857
    exact (inferInstance))
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 Shared02.fact105 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact361 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact360 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact362 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h862 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h864 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h864
  have _h863 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h864
    exact (inferInstance))
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact223 Shared02.fact110 Shared01.fact215 Shared02.fact105 Shared01.fact226 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact363 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact361 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact364 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic33 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact365 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared01.fact209 Shared02.fact61 Shared01.fact219 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact366 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic36 _ _ _ Shared01.fact218 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact367 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact230 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact368 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact231 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact369 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact232 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact370 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact243 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact371 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact210 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact372 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic55 _ _ _ Shared01.fact223 Shared02.fact110 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact373 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic183 _ _ _ _ Shared03.fact308 Shared03.fact319 Shared03.fact333 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact374 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ Shared03.fact333 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact375 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ Shared03.fact345 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact376 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ Shared03.fact342 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact377 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic15 _ _ _ _ Shared03.fact317 fact376 Shared03.fact324 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact378 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ Shared03.fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact379 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact378 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h901 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h900 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared03.fact321 Shared03.fact334 h901
  exact h900
private theorem fact381 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic182 _ _ _ fact134 fact145 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact382 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact150 fact152 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact383 : BaireSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact130 fact150 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact384 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  propLogic16 _ _ _ _ _ fact134 fact383 fact155 fact119 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact385 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic15 _ _ _ _ fact160 fact135 fact122 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact386 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ fact164 fact122 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact387 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact386 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact388 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ fact159 fact122 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact389 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact390 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic26 _ _ _ Shared01.fact216 Shared01.fact236 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact391 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic23 _ _ _ fact390 Shared01.fact234 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact392 : T0Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared01.fact222 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidDendrite)))
private theorem fact393 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ _ Shared01.fact209 Shared01.fact216 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact394 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic237 _ _ _ _ _ fact392 fact393 Shared01.fact235 Shared01.fact238 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.RigidDendrite)))
private theorem fact395 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic14 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact396 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ _ Shared01.fact214 Shared01.fact225 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact0, fact1, fact2, fact3, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact4, fact13, fact14, fact15, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29, fact28, fact30, fact31, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact4) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact28) (dec_false fact30) (dec_true fact31) (dec_true fact32) (dec_true fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact34, fact35⟩, realises32⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact41, fact42, fact43, fact45, fact47, fact44, fact48, fact49, fact50, fact51, fact39, fact52, fact46, fact53, fact54, fact55, fact58, fact59, fact60, fact38, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact44) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact39) (dec_false fact52) (dec_false fact46) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_true fact38) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact72, fact73⟩, realises45⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact74, fact75, fact76, fact77, fact80, fact79, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact93, fact94, fact95, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact79) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_true fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact109, fact110⟩, realises62⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact111, fact112, fact114, fact115, fact118, fact124, fact126, fact128, fact138, fact142, fact144, fact146, fact117, fact147, fact148, fact149, fact154, fact156, fact157, fact158, fact161, fact162, fact166, fact167, fact168, fact170, fact171, fact178, fact179, fact180, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact111) (dec_false fact112) (dec_true fact114) (dec_false fact115) (dec_false fact118) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact138) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact117) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact154) (dec_true fact156) (dec_false fact157) (dec_true fact158) (dec_false fact161) (dec_false fact162) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact170) (dec_false fact171) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact183, fact184⟩, realises129⟩
-- 0010000000001000110000000001111: product(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) := ⟨fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact202, fact203, fact207, fact208, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact219, fact220, fact221, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.RigidDendrite) × (ℕ)) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact202) (dec_true fact203) (dec_false fact207) (dec_false fact208) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact219) (dec_true fact220) (dec_true fact221) (dec_true fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (ℕ)), inferInstance, ⟨fact225, fact226⟩, realises133⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact227, fact228, fact229, fact230, fact233, fact232, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact257, fact256, fact258, fact259, fact260, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact233) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact246) (dec_true fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact257) (dec_false fact256) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact262, fact263⟩, realises137⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact264, fact265, fact266, fact267, fact270, fact269, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact270) (dec_false fact269) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact283) (dec_true fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact298, fact299⟩, realises138⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact329, fact330, fact331, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact335, fact336⟩, realises142⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact337, fact338, fact339, fact340, fact343, fact342, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact343) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_true fact356) (dec_true fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact371, fact372⟩, realises145⟩
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared03.fact317, Shared03.fact316, Shared03.fact337, fact373, fact374, Shared03.fact339, Shared03.fact343, Shared03.fact344, Shared03.fact346, Shared03.fact341, Shared03.fact332, Shared03.fact340, Shared03.fact333, Shared03.fact315, Shared03.fact323, Shared03.fact311, fact375, Shared03.fact310, Shared03.fact338, fact377, Shared03.fact325, fact378, Shared03.fact326, fact379, Shared03.fact322, fact380, Shared03.fact334, Shared03.fact331, Shared03.fact330, Shared03.fact328, Shared03.fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared03.fact317) (dec_true Shared03.fact316) (dec_true Shared03.fact337) (dec_false fact373) (dec_false fact374) (dec_false Shared03.fact339) (dec_false Shared03.fact343) (dec_false Shared03.fact344) (dec_false Shared03.fact346) (dec_false Shared03.fact341) (dec_false Shared03.fact332) (dec_false Shared03.fact340) (dec_false Shared03.fact333) (dec_true Shared03.fact315) (dec_false Shared03.fact323) (dec_false Shared03.fact311) (dec_false fact375) (dec_false Shared03.fact310) (dec_false Shared03.fact338) (dec_false fact377) (dec_false Shared03.fact325) (dec_false fact378) (dec_false Shared03.fact326) (dec_false fact379) (dec_true Shared03.fact322) (dec_false fact380) (dec_false Shared03.fact334) (dec_false Shared03.fact331) (dec_false Shared03.fact330) (dec_false Shared03.fact328) (dec_false Shared03.fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared03.fact308, Shared03.fact319⟩, realises172⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact160, fact120, fact113, fact381, fact121, fact123, fact125, fact127, fact137, fact141, fact143, fact145, fact116, fact119, fact159, fact129, fact382, fact155, fact384, fact385, fact386, fact387, fact165, fact388, fact164, fact169, fact136, fact177, fact176, fact175, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact160) (dec_true fact120) (dec_true fact113) (dec_false fact381) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact137) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact116) (dec_true fact119) (dec_true fact159) (dec_true fact129) (dec_true fact382) (dec_true fact155) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact165) (dec_false fact388) (dec_true fact164) (dec_false fact169) (dec_false fact136) (dec_false fact177) (dec_false fact176) (dec_false fact175) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact182, fact163⟩, realises179⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared01.fact215, fact389, Shared01.fact235, fact391, fact394, Shared01.fact241, Shared01.fact240, Shared01.fact242, Shared01.fact233, Shared01.fact238, Shared01.fact234, Shared01.fact237, Shared01.fact229, fact205, Shared01.fact214, Shared01.fact209, fact201, Shared01.fact227, fact206, fact96, fact209, fact395, Shared01.fact226, fact396, Shared01.fact221, Shared01.fact219, Shared01.fact218, Shared01.fact230, Shared01.fact231, Shared01.fact232, Shared01.fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared01.fact215) (dec_true fact389) (dec_true Shared01.fact235) (dec_false fact391) (dec_false fact394) (dec_false Shared01.fact241) (dec_false Shared01.fact240) (dec_false Shared01.fact242) (dec_false Shared01.fact233) (dec_false Shared01.fact238) (dec_false Shared01.fact234) (dec_false Shared01.fact237) (dec_true Shared01.fact229) (dec_true fact205) (dec_true Shared01.fact214) (dec_true Shared01.fact209) (dec_true fact201) (dec_true Shared01.fact227) (dec_false fact206) (dec_false fact96) (dec_false fact209) (dec_false fact395) (dec_false Shared01.fact226) (dec_false fact396) (dec_true Shared01.fact221) (dec_false Shared01.fact219) (dec_false Shared01.fact218) (dec_true Shared01.fact230) (dec_true Shared01.fact231) (dec_true Shared01.fact232) (dec_true Shared01.fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared01.fact210, Shared01.fact223⟩, realises188⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
