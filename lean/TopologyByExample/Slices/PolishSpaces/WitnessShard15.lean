/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp1 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)
private noncomputable abbrev sp2 := ((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp3 := unitInterval ⊕ unitInterval
private noncomputable abbrev sp4 := (Bool) × (Circle × Circle)
private noncomputable abbrev sp5 := (Circle × Circle) ⊕ (Bool)
private noncomputable abbrev sp6 := (ℕ → ℝ) ⊕ (unitInterval)
private theorem fact0 : ¬(PreconnectedSpace (sp2)) :=
  have h4 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h4
  have h5 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h5
  have h3 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h3
  have _h2 : Nonempty ((Circle × Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h7 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h7
  have _h6 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h7
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h12
  have h13 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h13
  have h11 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h11
  have _h10 : Nonempty ((Circle × Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h15 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h15
  have _h14 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h15
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact3 : ¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact8 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic47 _ _ _ fact7 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h34 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic152 _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact11 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact10 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact11 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact13 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h42 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h43 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic152 _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact14 : ¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact13 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact14 («conditional_rule.sum-totally-disconnected» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact16 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h50 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h51 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic152 _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact17 : ¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic47 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact19 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h58 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h59 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic152 _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact20 : ¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact21 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ fact20 («conditional_rule.sum-zero-dimensional» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact22 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact22 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic47 _ _ _ fact23 («conditional_rule.sum-scattered» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact25 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact26 : ¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact25 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact27 : ¬(DiscreteTopology (sp2)) :=
  propLogic47 _ _ _ fact26 («conditional_rule.sum-discrete» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h78 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h79 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic157 _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact28 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact30 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic47 _ _ _ fact29 («conditional_rule.sum-punctiform» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact31 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact32 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact33 : CompactSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact3 Shared00.fact3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact34 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact35 : CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact33 fact34 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact36 : CompactSpace (sp2) :=
  propLogic64 _ _ _ fact35 Shared03.fact43 («conditional_rule.sum-compact» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact37 : RegularSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact14 Shared00.fact14 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact38 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact39 : RegularSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact37 fact38 («conditional_rule.sum-regular» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact40 : RegularSpace (sp2) :=
  propLogic64 _ _ _ fact39 Shared03.fact70 («conditional_rule.sum-regular» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact41 : WeaklyLocallyCompactSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact5 Shared00.fact5 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact42 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact43 : WeaklyLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact41 fact42 («conditional_rule.sum-weakly-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact44 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic64 _ _ _ fact43 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact45 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact46 : SigmaCompactSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact13 Shared00.fact13 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact47 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact48 : SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact46 fact47 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact49 : SigmaCompactSpace (sp2) :=
  propLogic64 _ _ _ fact48 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact51 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h128 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h128
  have h129 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h129
  have h127 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h127
  have _h126 : Nonempty ((Circle × Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h131 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h131
  have _h130 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h131
    exact (inferInstance))
  propLogic69 _ _ _ fact3 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact54 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact55 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact56 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact57 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact58 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact58 fact25 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact60 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h148 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact34 fact55 fact56 fact57 fact59 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact61 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact54 fact60 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact62 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact61 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact65 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h159 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h160 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic177 _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact66 : ¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ fact33 fact34 fact65 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact67 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ fact35 Shared03.fact43 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact69 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact68 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic47 _ _ _ fact69 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact72 : ¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ fact71 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact73 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic47 _ _ _ fact72 («conditional_rule.sum-dim-at-most-one» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact74 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact75 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact76 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact77 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact78 : TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact74 fact77 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact79 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic64 _ _ _ fact78 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact80 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact23 Shared00.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact81 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact82 : TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact80 fact81 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact83 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic64 _ _ _ fact82 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact84 : SecondCountableTopology (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact22 Shared00.fact22 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact85 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic178 _ _ _ _ _ Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact22 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact86 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact87 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic12 _ _ _ _ fact84 fact86 fact80 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact88 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h200 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h199 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact88 h200
    exact h199
private theorem fact90 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact56 fact89 fact81 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact91 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact87 fact90 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact92 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic64 _ _ _ fact91 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact93 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact6 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact94 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact95 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact93 fact94 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact96 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic64 _ _ _ fact95 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact97 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact40 Shared00.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact98 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact99 : TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ fact97 fact98 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact100 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic64 _ _ _ fact99 Shared03.fact73 («conditional_rule.sum-separable» (X := ((Circle × Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact101 : ¬(PreconnectedSpace (sp6)) :=
  have _h221 : Nonempty (ℕ → ℝ) := inferInstance
  have _h222 : Nonempty unitInterval := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact102 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h225 : Nonempty (ℕ → ℝ) := inferInstance
  have _h226 : Nonempty unitInterval := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact103 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic91 _ _ _ Shared00.fact102 Shared00.fact87 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact104 : LocallyConnectedSpace (sp6) :=
  propLogic79 _ _ _ fact103 Shared03.fact107 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact105 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic24 _ _ fact101 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact106 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact107 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic55 _ _ _ fact106 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact108 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact107 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact114 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact110 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic55 _ _ _ fact109 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact111 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact113 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact112 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic55 _ _ _ fact111 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact113 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact115 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic55 _ _ _ fact113 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact115 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact117 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic55 _ _ _ fact115 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact117 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic55 _ _ _ fact117 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact119 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact120 : ¬(DiscreteTopology (sp6)) :=
  propLogic55 _ _ _ fact119 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact121 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact109 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact122 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic55 _ _ _ fact121 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact123 : ¬(ContractibleSpace (sp6)) :=
  propLogic24 _ _ fact102 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact125 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact82 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact126 : ¬(CompactSpace (sp6)) :=
  propLogic55 _ _ _ fact125 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact127 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact128 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic55 _ _ _ fact127 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact129 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic24 _ _ fact128 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact130 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact131 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic55 _ _ _ fact130 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact132 : BaireSpace unitInterval :=
  propLogic1 _ _ _ Shared03.fact95 Shared03.fact110 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
private theorem fact133 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
private theorem fact134 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic32 _ _ _ _ _ Shared03.fact101 fact132 Shared03.fact115 fact133 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
private theorem fact135 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic48 _ _ _ fact134 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact136 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact137 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic57 _ _ fact136 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic54 _ _ _ fact137 Shared03.fact104 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact139 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact127 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
private theorem fact140 : LocallyCompactSpace unitInterval :=
  propLogic1 _ _ _ Shared03.fact110 Shared03.fact86 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact141 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h299 : Nonempty (ℕ → ℝ) := inferInstance
  have _h300 : Nonempty unitInterval := inferInstance
  propLogic184 _ _ _ _ _ fact139 fact140 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact142 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic24 _ _ fact141 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact143 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact109 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact144 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ fact143 Shared03.fact114 fact136 fact140 Shared03.fact92 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic24 _ _ fact142 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact146 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ Shared00.fact93 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact147 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic7 _ _ fact119 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℝ)))
private theorem fact148 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (ℕ → ℝ)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic82 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact150 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact110 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact151 : SecondCountableTopology (sp6) :=
  propLogic79 _ _ _ fact150 Shared03.fact113 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic55 _ _ _ fact152 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h325 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h318 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact151 fact153 h325
  exact h318
private theorem fact155 : RegularSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact106 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact156 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact103 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact157 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact158 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact159 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact160 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic29 _ _ _ _ fact150 fact158 fact159 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact161 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic30 _ _ _ _ fact150 fact155 fact160 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact162 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact161 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact163 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic55 _ _ _ fact162 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact164 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic55 _ _ _ fact161 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact165 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic55 _ _ _ fact160 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact166 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic55 _ _ _ fact159 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact167 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact83 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic79 _ _ _ fact167 Shared03.fact87 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact169 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic79 _ _ _ fact143 Shared03.fact114 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact170 : ¬(PreconnectedSpace (sp4)) :=
  have h356 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h356
  have _h355 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h356
    exact (inferInstance))
  have h358 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h358
  have h359 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h359
  have _h357 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ Shared03.fact50 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact171 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h363 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h363
  have _h362 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h363
    exact (inferInstance))
  have h365 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h365
  have h366 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h366
  have _h364 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ Shared03.fact51 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact172 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact35 Shared00.fact35 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact173 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact66 fact172 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact174 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact175 : ¬(Subsingleton (Circle × Circle)) :=
  have h375 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h375
  have h376 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h376
  have _h374 : Nonempty (Circle × Circle) := inferInstance
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact176 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact49 fact175 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact177 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact176 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact178 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h383 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h383
  have _h382 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h383
    exact (inferInstance))
  have h385 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h385
  have h386 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h386
  have _h384 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ _ fact10 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact179 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h390 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h390
  have _h389 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h390
    exact (inferInstance))
  have h392 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h392
  have h393 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h393
  have _h391 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ _ fact13 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact180 : ¬(TotallySeparatedSpace (sp4)) :=
  have h397 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h397
  have _h396 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h397
    exact (inferInstance))
  have h399 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h399
  have h400 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h400
  have _h398 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ _ fact16 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h404 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h404
  have _h403 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h404
    exact (inferInstance))
  have h406 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h406
  have h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h407
  have _h405 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ _ fact19 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact182 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h411 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h412 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic152 _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact183 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h415 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h415
  have _h414 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h415
    exact (inferInstance))
  have h417 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h417
  have h418 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h418
  have _h416 : Nonempty (Circle × Circle) := inferInstance
  propLogic43 _ _ _ fact182 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact184 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h422 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic118 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact185 : ¬(DiscreteTopology (sp4)) :=
  have h425 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h425
  have _h424 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h425
    exact (inferInstance))
  propLogic85 _ _ fact184 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact186 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h429 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h429
  have _h428 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h429
    exact (inferInstance))
  have h431 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h431
  have h432 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h432
  have _h430 : Nonempty (Circle × Circle) := inferInstance
  propLogic63 _ _ _ fact28 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact187 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact74 fact46 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact188 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact70 fact37 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact189 : T1Space (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact16 Shared00.fact16 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact190 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared03.fact77 fact189 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact191 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h445 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h445
  have _h444 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h445
    exact (inferInstance))
  have h447 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h447
  have h448 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h448
  have _h446 : Nonempty (Circle × Circle) := inferInstance
  propLogic63 _ _ _ fact71 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic113 _ _ _ _ _ fact187 fact188 fact190 fact191 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact193 : ¬(ContractibleSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact52 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact194 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic86 _ _ _ Shared03.fact59 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact195 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact43 fact33 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact196 : LocallyCompactSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact33 Shared00.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact197 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact65 fact196 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact198 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic162 _ _ Shared00.fact36 Shared00.fact36 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact199 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic58 _ _ _ Shared03.fact67 fact198 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact200 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic152 _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact201 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic43 _ _ _ fact200 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact202 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact29 Shared00.fact29 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact203 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact63 fact202 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact204 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact205 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact206 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact42 fact205 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact207 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic163 _ _ _ _ _ Shared03.fact44 fact54 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact208 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic1 _ _ _ Shared03.fact39 fact204 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact209 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h483 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h483
  have _h482 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h483
    exact (inferInstance))
  have h485 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h485
  have h486 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h486
  have _h484 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ Shared03.fact71 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact210 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h490 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h490
  have _h489 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h490
    exact (inferInstance))
  have h492 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h492
  have h493 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h493
  have _h491 : Nonempty (Circle × Circle) := inferInstance
  propLogic150 _ _ _ _ _ fact33 fact65 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact211 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h497 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h497
  have _h496 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h497
    exact (inferInstance))
  have h499 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h499
  have h500 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h500
  have _h498 : Nonempty (Circle × Circle) := inferInstance
  propLogic63 _ _ _ fact68 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact212 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic164 _ _ _ _ _ _ _ _ Shared03.fact44 fact74 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact213 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact56 fact80 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact214 : SecondCountableTopology (sp4) :=
  propLogic1 _ _ _ Shared03.fact72 fact84 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact215 : CompletelyNormalSpace (sp4) :=
  have h511 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h511
  have _h510 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h511
    exact (inferInstance))
  propLogic90 _ _ _ Shared03.fact44 fact86 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact216 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact214 fact215 fact213 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact45 fact93 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact218 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact73 fact97 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact219 : ¬(PreconnectedSpace (sp5)) :=
  have h520 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h520
  have h521 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h521
  have _h519 : Nonempty (Circle × Circle) := inferInstance
  have h523 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h523
  have _h522 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h523
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h527 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h527
  have h528 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h528
  have _h526 : Nonempty (Circle × Circle) := inferInstance
  have h530 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h530
  have _h529 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h530
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : LocallyConnectedSpace (sp5) :=
  propLogic79 _ _ _ fact172 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact222 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic24 _ _ fact219 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact223 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic55 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact225 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact226 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact227 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic55 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact229 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic55 _ _ _ fact182 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact230 : ¬(DiscreteTopology (sp5)) :=
  propLogic55 _ _ _ fact184 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic55 _ _ _ fact28 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : ¬(ContractibleSpace (sp5)) :=
  propLogic24 _ _ fact220 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact233 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact219 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact234 : CompactSpace (sp5) :=
  propLogic79 _ _ _ fact33 Shared03.fact43 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact235 : RegularSpace (sp5) :=
  propLogic79 _ _ _ fact37 Shared03.fact70 («conditional_rule.sum-regular» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact236 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic79 _ _ _ fact41 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact237 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact238 : SigmaCompactSpace (sp5) :=
  propLogic79 _ _ _ fact46 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic48 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h574 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h574
  have h575 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h575
  have _h573 : Nonempty (Circle × Circle) := inferInstance
  have h577 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h577
  have _h576 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h577
    exact (inferInstance))
  propLogic105 _ _ _ _ _ fact13 Shared03.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic24 _ _ fact241 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact243 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic14 _ _ _ fact54 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic24 _ _ fact242 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact245 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact246 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic108 _ _ _ _ _ fact33 Shared03.fact43 fact65 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact247 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic55 _ _ _ fact68 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic55 _ _ _ fact71 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact249 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact74 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact250 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact80 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact251 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact87 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact252 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ fact93 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact253 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ fact97 Shared03.fact73 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact254 : ¬(PreconnectedSpace (sp3)) :=
  have _h604 : Nonempty unitInterval := inferInstance
  have _h605 : Nonempty unitInterval := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact255 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h608 : Nonempty unitInterval := inferInstance
  have _h609 : Nonempty unitInterval := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact256 : LocallyConnectedSpace (sp3) :=
  propLogic166 _ _ Shared03.fact107 Shared03.fact107 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact257 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ fact254 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact258 : T1Space (sp3) :=
  propLogic166 _ _ Shared03.fact102 Shared03.fact102 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic152 _ _ Shared03.fact118 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact260 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic23 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact261 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic152 _ _ Shared03.fact117 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact262 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic152 _ _ Shared03.fact119 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic152 _ _ Shared03.fact121 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact264 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic152 _ _ Shared03.fact111 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact265 : ¬(DiscreteTopology (sp3)) :=
  propLogic152 _ _ Shared03.fact97 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact266 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic152 _ _ Shared03.fact109 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact267 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic166 _ _ Shared03.fact100 Shared03.fact100 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact268 : ¬(ContractibleSpace (sp3)) :=
  propLogic24 _ _ fact255 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact269 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact270 : CompactSpace (sp3) :=
  propLogic166 _ _ Shared03.fact84 Shared03.fact84 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact271 : RegularSpace (sp3) :=
  propLogic166 _ _ Shared03.fact110 Shared03.fact110 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact272 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic166 _ _ Shared03.fact86 Shared03.fact86 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact273 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact274 : SigmaCompactSpace (sp3) :=
  propLogic166 _ _ Shared03.fact115 Shared03.fact115 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic152 _ _ fact134 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact276 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic162 _ _ Shared03.fact104 Shared03.fact104 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact277 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic166 _ _ Shared03.fact93 Shared03.fact93 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact278 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic185 _ _ _ _ fact277 fact261 fact270 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-not-compact» (X := (sp3)) (h3 := h3))
private theorem fact279 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact278 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact280 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact281 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact279 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact282 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic19 _ _ _ Shared03.fact93 Shared03.fact109 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (unitInterval)) (h2 := h2))
private theorem fact283 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic157 _ _ fact282 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h666 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h665 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic186 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) Shared03.fact84 Shared03.fact84 Shared03.fact88 Shared03.fact88 h666
    exact h665
private theorem fact285 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic166 _ _ Shared03.fact96 Shared03.fact96 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact286 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic166 _ _ Shared03.fact99 Shared03.fact99 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact287 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic166 _ _ Shared03.fact94 Shared03.fact94 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact288 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic166 _ _ Shared03.fact120 Shared03.fact120 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact289 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic166 _ _ Shared03.fact87 Shared03.fact87 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact290 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic166 _ _ Shared03.fact114 Shared03.fact114 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact291 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact91 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact292 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact291 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact293 : PreconnectedSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact10 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact294 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact295 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact294 Shared02.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact296 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact108 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact297 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact296 Shared02.fact82 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact298 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact9 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact299 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact300 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact299 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact301 : ¬(LocallyConnectedSpace (sp0)) :=
  have h702 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h702
  have h703 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h703
  have h701 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h701
  have h705 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h705
  have h706 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h706
  have h704 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h704
  have _h700 : Nonempty (sp1) := inferInstance
  have _h707 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact24 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact302 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact303 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h715 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic85 _ _ fact302 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact304 : ¬(DiscreteTopology (sp1)) :=
  have h718 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h718
  have h719 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h719
  have _h717 : Nonempty (Circle × Circle) := inferInstance
  propLogic85 _ _ fact303 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact305 : ¬(Subsingleton (sp1)) :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact306 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic84 _ _ _ fact305 Shared02.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact307 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact308 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h728 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h728
  have h729 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h729
  have h727 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h727
  have h731 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h731
  have h732 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h732
  have h730 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h730
  have _h726 : Nonempty (sp1) := inferInstance
  have _h733 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact40 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact309 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h738 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h738
  have h739 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h739
  have h737 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h737
  have h741 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h741
  have h742 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h742
  have h740 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h740
  have _h736 : Nonempty (sp1) := inferInstance
  have _h743 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact35 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact310 : ¬(TotallySeparatedSpace (sp0)) :=
  have h748 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h748
  have h749 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h749
  have h747 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h747
  have h751 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h751
  have h752 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h752
  have h750 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h750
  have _h746 : Nonempty (sp1) := inferInstance
  have _h753 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact41 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h758 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h758
  have h759 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h759
  have h757 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h757
  have h761 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h761
  have h762 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h762
  have h760 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h760
  have _h756 : Nonempty (sp1) := inferInstance
  have _h763 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact43 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h768 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h768
  have h769 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h769
  have h767 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h767
  have h771 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h771
  have h772 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h772
  have h770 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h770
  have _h766 : Nonempty (sp1) := inferInstance
  have _h773 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact38 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact313 : ¬(DiscreteTopology (sp0)) :=
  have _h776 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic85 _ _ fact304 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact314 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h781 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h781
  have h782 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h782
  have h780 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h780
  have h784 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h784
  have h785 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h785
  have h783 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h783
  have _h779 : Nonempty (sp1) := inferInstance
  have _h786 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic63 _ _ _ Shared02.fact36 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact87 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact316 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact315 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact317 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ fact316 fact93 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact318 : BaireSpace (sp1) :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact319 : T1Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact320 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact319 Shared02.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact321 : T1Space (sp1) :=
  propLogic1 _ _ _ fact320 fact189 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact322 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact323 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic31 _ _ _ _ fact291 fact319 fact322 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact324 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact323 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact325 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic47 _ _ _ fact324 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact326 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h813 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h813
  have h814 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h814
  have h812 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h812
  have h816 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h816
  have h817 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h817
  have h815 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h815
  have _h811 : Nonempty (sp1) := inferInstance
  have _h818 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ fact318 fact321 fact325 Shared02.fact35 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact327 : ¬(ContractibleSpace (sp1)) :=
  propLogic43 _ _ _ fact174 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact328 : ¬(ContractibleSpace (sp0)) :=
  propLogic47 _ _ _ fact327 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact329 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic49 _ _ _ Shared02.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact330 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic86 _ _ _ fact329 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact331 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic86 _ _ _ fact330 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact332 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h833 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h834 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ _ _ Shared02.fact78 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact333 : ¬(CompactSpace (sp1)) :=
  have h837 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h837
  have h838 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h838
  have _h836 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h840 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h840
  have h841 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h841
  have _h839 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact332 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact334 : ¬(CompactSpace (sp0)) :=
  have h845 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h845
  have h846 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h846
  have h844 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h844
  have h848 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h848
  have h849 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h849
  have h847 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h847
  have _h843 : Nonempty (sp1) := inferInstance
  have _h850 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ fact333 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact335 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h856 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h857 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ _ _ Shared02.fact77 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact336 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have h860 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h860
  have h861 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h861
  have _h859 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h863 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h863
  have h864 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h864
  have _h862 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact335 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact337 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h868 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h868
  have h869 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h869
  have h867 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h867
  have h871 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h871
  have h872 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h872
  have h870 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h870
  have _h866 : Nonempty (sp1) := inferInstance
  have _h873 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ fact336 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact338 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact337 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact339 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic52 _ _ Shared03.fact84 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact340 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact339 Shared02.fact92 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact341 : SigmaCompactSpace (sp1) :=
  propLogic1 _ _ _ fact340 fact46 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact342 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact341 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact343 : T2Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact101 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact344 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact345 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact346 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ _ _ _ fact343 fact344 fact339 fact345 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact347 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic54 _ _ _ fact346 Shared02.fact98 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact348 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic58 _ _ _ fact347 fact198 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact349 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic58 _ _ _ fact348 Shared02.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact350 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic43 _ _ _ Shared02.fact28 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact351 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact343 Shared02.fact88 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact352 : T2Space (Circle × Circle) :=
  propLogic151 _ _ Shared00.fact15 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact353 : T2Space (sp1) :=
  propLogic1 _ _ _ fact351 fact352 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact354 : T2Space (sp0) :=
  propLogic1 _ _ _ fact353 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact355 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ _ fact354 fact338 fact349 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact356 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact355 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact357 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact113 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact358 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact357 Shared02.fact100 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact359 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ fact358 fact84 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact360 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact359 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact361 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact317 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact362 : BaireSpace (sp0) :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ _ fact342 fact360 fact354 fact362 fact338 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact356 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h929 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h929
  have h930 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h930
  have h928 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h928
  have h932 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h932
  have h933 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h933
  have h931 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h931
  have _h927 : Nonempty (sp1) := inferInstance
  have _h934 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic63 _ _ _ Shared02.fact37 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact366 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h939 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h939
  have h940 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h940
  have h938 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h938
  have h942 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h942
  have h943 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h943
  have h941 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h941
  have _h937 : Nonempty (sp1) := inferInstance
  have _h944 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic150 _ _ _ _ _ Shared02.fact1 Shared02.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact367 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact118 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact368 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h951 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h952 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact367 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact369 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have h955 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h955
  have h956 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h956
  have _h954 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h958 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h958
  have h959 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h959
  have _h957 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact368 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact370 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h963 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h963
  have h964 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h964
  have h962 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h962
  have h966 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h966
  have h967 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h967
  have h965 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h965
  have _h961 : Nonempty (sp1) := inferInstance
  have _h968 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic84 _ _ _ fact369 Shared02.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact371 : RegularSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact110 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact372 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact85 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact373 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact374 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact375 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact376 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ _ _ fact357 fact374 fact375 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact377 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic30 _ _ _ _ fact357 fact371 fact376 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact378 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact377 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact379 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h987 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h988 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact378 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact380 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have h991 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h991
  have h992 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h992
  have _h990 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h994 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h994
  have h995 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h995
  have _h993 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ fact379 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact381 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h999 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h999
  have h1000 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1000
  have h998 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h998
  have h1002 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1002
  have h1003 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1003
  have h1001 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1001
  have _h997 : Nonempty (sp1) := inferInstance
  have _h1004 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact380 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact382 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1009 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1010 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact377 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact383 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have h1013 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1013
  have h1014 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1014
  have _h1012 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1016 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1016
  have h1017 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1017
  have _h1015 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ fact382 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact384 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h1021 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1021
  have h1022 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1022
  have h1020 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1020
  have h1024 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1024
  have h1025 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1025
  have h1023 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1023
  have _h1019 : Nonempty (sp1) := inferInstance
  have _h1026 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact383 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact385 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1031 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1032 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact376 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact386 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have h1035 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1035
  have h1036 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1036
  have _h1034 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1038 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1038
  have h1039 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1039
  have _h1037 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ fact385 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact387 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h1043 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1043
  have h1044 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1044
  have h1042 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1042
  have h1046 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1046
  have h1047 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1047
  have h1045 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1045
  have _h1041 : Nonempty (sp1) := inferInstance
  have _h1048 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact386 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact388 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1053 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1054 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact375 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact389 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have h1057 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1057
  have h1058 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1058
  have _h1056 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1060 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1060
  have h1061 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1061
  have _h1059 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ fact388 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact390 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h1065 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1065
  have h1066 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1066
  have h1064 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1064
  have h1068 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1068
  have h1069 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1069
  have h1067 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1067
  have _h1063 : Nonempty (sp1) := inferInstance
  have _h1070 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic86 _ _ _ fact389 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact391 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact114 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact392 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact391 Shared02.fact99 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact393 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ fact392 fact97 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact394 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact393 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact395 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic139 _ _ _ Shared03.fact107 Shared03.fact91 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact396 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact395 Shared02.fact97 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact397 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ _ fact396 fact172 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact398 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact303 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact399 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic84 _ _ _ fact398 fact175 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact400 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact399 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact401 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact117 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact402 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1096 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1097 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact401 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact403 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have h1100 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1100
  have h1101 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1101
  have _h1099 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1103 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1103
  have h1104 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1104
  have _h1102 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact402 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact404 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact119 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact405 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1110 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1111 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact404 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact406 : ¬(TotallySeparatedSpace (sp1)) :=
  have h1114 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1114
  have h1115 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1115
  have _h1113 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1117 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1117
  have h1118 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1118
  have _h1116 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact405 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact407 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact121 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact408 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1124 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1125 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact407 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h1128 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1128
  have h1129 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1129
  have _h1127 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1131 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1131
  have h1132 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1132
  have _h1130 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact408 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact410 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact411 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1138 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1139 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact410 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact412 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have h1142 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1142
  have h1143 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1143
  have _h1141 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1145 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1145
  have h1146 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1146
  have _h1144 : Nonempty (Circle × Circle) := inferInstance
  propLogic47 _ _ _ fact411 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact413 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact367 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact414 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1152 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1153 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact413 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact415 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have h1156 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1156
  have h1157 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1157
  have _h1155 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1159 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1159
  have h1160 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1160
  have _h1158 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ fact414 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact416 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact417 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have h1166 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1166
  have h1167 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1167
  have _h1165 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1169 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1169
  have h1170 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1170
  have _h1168 : Nonempty (Circle × Circle) := inferInstance
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ fact416 fact320 fact324 fact13 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact418 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ fact336 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact419 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic114 _ _ _ _ fact353 fact418 fact348 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact420 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact419 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact421 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic115 _ _ _ _ _ _ fact341 fact359 fact353 fact318 fact418 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact422 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact420 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact423 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact424 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1184 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1185 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact423 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact425 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have h1188 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1188
  have h1189 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1189
  have _h1187 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1191 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1191
  have h1192 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1192
  have _h1190 : Nonempty (Circle × Circle) := inferInstance
  propLogic86 _ _ _ fact424 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact426 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have h1196 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1196
  have h1197 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1197
  have _h1195 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1199 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1199
  have h1200 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1200
  have _h1198 : Nonempty (Circle × Circle) := inferInstance
  propLogic150 _ _ _ _ _ fact33 fact65 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact427 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have h1204 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1204
  have h1205 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1205
  have _h1203 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1207 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1207
  have h1208 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1208
  have _h1206 : Nonempty (Circle × Circle) := inferInstance
  propLogic84 _ _ _ fact368 fact10 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact428 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic37 _ _ _ Shared03.fact105 Shared03.fact97 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact429 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic7 _ _ fact428 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact430 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact431 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic24 _ _ fact430 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact432 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic24 _ _ fact431 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact0, fact1, fact4, fact5, fact9, fact12, fact15, fact18, fact21, fact24, fact27, fact30, fact8, fact31, fact32, fact36, fact45, fact49, fact50, fact51, fact52, fact53, fact62, fact63, fact64, fact67, fact70, fact73, fact79, fact83, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact0) (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_false fact9) (dec_false fact12) (dec_false fact15) (dec_false fact18) (dec_false fact21) (dec_false fact24) (dec_false fact27) (dec_false fact30) (dec_false fact8) (dec_false fact31) (dec_false fact32) (dec_true fact36) (dec_true fact45) (dec_true fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact70) (dec_false fact73) (dec_true fact79) (dec_true fact83) (dec_true fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact96, fact100⟩, realises33⟩
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact101, fact102, fact104, fact105, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact107, fact123, fact124, fact126, fact129, fact131, fact135, fact138, fact141, fact142, fact144, fact145, fact149, fact154, fact153, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact101) (dec_false fact102) (dec_true fact104) (dec_false fact105) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact107) (dec_false fact123) (dec_false fact124) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_false fact135) (dec_false fact138) (dec_false fact141) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact149) (dec_false fact154) (dec_false fact153) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact168, fact169⟩, realises61⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact170, fact171, fact173, fact176, fact177, fact178, fact179, fact180, fact181, fact183, fact185, fact186, fact192, fact193, fact194, fact195, fact197, fact187, fact199, fact201, fact203, fact206, fact207, fact208, fact209, fact210, fact211, fact191, fact212, fact213, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact170) (dec_false fact171) (dec_true fact173) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact197) (dec_true fact187) (dec_false fact199) (dec_false fact201) (dec_true fact203) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact191) (dec_true fact212) (dec_true fact213) (dec_true fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact217, fact218⟩, realises78⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact219, fact220, fact221, fact222, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact223, fact232, fact233, fact234, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact223) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact237) (dec_true fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact252, fact253⟩, realises80⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨fact254, fact255, fact256, fact257, fact260, fact259, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact273, fact274, fact275, fact276, fact278, fact279, fact280, fact281, fact283, fact284, fact277, fact285, fact286, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact260) (dec_false fact259) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_true fact284) (dec_true fact277) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact289, fact290⟩, realises90⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact295, fact300, fact301, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact326, fact328, fact331, fact334, fact338, fact342, fact349, fact350, fact355, fact356, fact363, fact364, fact365, fact366, fact370, fact381, fact384, fact387, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact295) (dec_true fact300) (dec_false fact301) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact326) (dec_false fact328) (dec_false fact331) (dec_false fact334) (dec_false fact338) (dec_true fact342) (dec_false fact349) (dec_false fact350) (dec_false fact355) (dec_false fact356) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact370) (dec_false fact381) (dec_false fact384) (dec_false fact387) (dec_false fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact361, fact394⟩, realises101⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact294, fact299, fact397, fact399, fact400, fact369, fact403, fact406, fact409, fact412, fact304, fact415, fact417, fact327, fact330, fact333, fact418, fact341, fact348, fact325, fact419, fact420, fact421, fact422, fact425, fact426, fact427, fact380, fact383, fact386, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact294) (dec_true fact299) (dec_true fact397) (dec_false fact399) (dec_false fact400) (dec_false fact369) (dec_false fact403) (dec_false fact406) (dec_false fact409) (dec_false fact412) (dec_false fact304) (dec_false fact415) (dec_false fact417) (dec_false fact327) (dec_false fact330) (dec_false fact333) (dec_false fact418) (dec_true fact341) (dec_false fact348) (dec_false fact325) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact380) (dec_false fact383) (dec_false fact386) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact317, fact393⟩, realises104⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared03.fact91, Shared03.fact108, Shared03.fact107, fact428, fact429, Shared03.fact118, Shared03.fact117, Shared03.fact119, Shared03.fact121, Shared03.fact111, Shared03.fact97, Shared03.fact109, Shared03.fact100, fact133, Shared03.fact90, Shared03.fact84, fact140, Shared03.fact115, fact134, Shared03.fact104, fact430, fact431, Shared03.fact92, fact432, fact282, Shared03.fact88, Shared03.fact93, Shared03.fact96, Shared03.fact99, Shared03.fact94, Shared03.fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared03.fact91) (dec_true Shared03.fact108) (dec_true Shared03.fact107) (dec_false fact428) (dec_false fact429) (dec_false Shared03.fact118) (dec_false Shared03.fact117) (dec_false Shared03.fact119) (dec_false Shared03.fact121) (dec_false Shared03.fact111) (dec_false Shared03.fact97) (dec_false Shared03.fact109) (dec_true Shared03.fact100) (dec_true fact133) (dec_true Shared03.fact90) (dec_true Shared03.fact84) (dec_true fact140) (dec_true Shared03.fact115) (dec_false fact134) (dec_false Shared03.fact104) (dec_false fact430) (dec_false fact431) (dec_false Shared03.fact92) (dec_false fact432) (dec_false fact282) (dec_true Shared03.fact88) (dec_true Shared03.fact93) (dec_true Shared03.fact96) (dec_true Shared03.fact99) (dec_true Shared03.fact94) (dec_true Shared03.fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared03.fact87, Shared03.fact114⟩, realises115⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
