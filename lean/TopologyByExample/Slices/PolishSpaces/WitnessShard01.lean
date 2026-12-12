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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp1 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev sp2 := ((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (OnePoint (ℕ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty Circle := by
  have h2 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℕ → ℕ) := by
  have h4 : Nonempty (ℕ → ℕ) := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h3 : Nonempty Circle := condition0
  have _h5 : Nonempty (ℕ → ℕ) := condition1
  propLogic106 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h8 : Nonempty Circle := condition0
  have _h9 : Nonempty (ℕ → ℕ) := condition1
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact4 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ Shared03.fact469 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact6 : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact538 Shared01.fact71 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared03.fact544 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic2 _ _ _ fact6 fact7 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact9 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared03.fact540 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared03.fact546 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact11 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared03.fact554 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ Shared03.fact472 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact13 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ Shared03.fact459 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared03.fact529 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact15 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact513 Shared01.fact81 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact18 : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ Shared03.fact446 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact19 : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ Shared03.fact466 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact20 : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ Shared03.fact478 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared01.fact133 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared03.fact521 Shared03.fact464 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition23 : Nontrivial Circle := by
  have h50 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h50
private theorem fact24 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h51 : Nontrivial Circle := condition23
  have _h52 : Nonempty (ℕ → ℕ) := condition1
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact107 Shared01.fact80 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact25 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact24 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact26 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic21 _ _ _ Shared03.fact495 Shared01.fact61 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact28 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic93 _ _ _ Shared01.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact29 : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact502 Shared03.fact475 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact30 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared03.fact509 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h67 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h62 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact29 fact30 h67
  exact h62
private theorem fact32 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact498 Shared01.fact67 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact33 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact499 Shared01.fact73 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact34 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact504 Shared03.fact455 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact35 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact549 Shared03.fact486 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact36 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact493 Shared03.fact449 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact37 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared03.fact501 Shared03.fact451 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty (ℕ → Bool) := by
  have h82 : Nonempty (ℕ → Bool) := inferInstance
  exact h82
private theorem fact39 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h81 : Nonempty Circle := condition0
  have _h83 : Nonempty (ℕ → Bool) := condition38
  propLogic106 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact40 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h86 : Nonempty Circle := condition0
  have _h87 : Nonempty (ℕ → Bool) := condition38
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact42 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic2 _ _ _ Shared03.fact539 Shared03.fact545 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact43 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact44 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ Shared02.fact224 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h100 : Nontrivial Circle := condition23
  have _h101 : Nonempty (ℕ → Bool) := condition38
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact107 Shared02.fact237 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact49 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic93 _ _ _ Shared02.fact227 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := by
  have h111 : Nonempty Circle := condition0
  let : Nonempty Circle := h111
  have h110 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  exact h110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty Bool := by
  have h114 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h114
  have h113 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h114
    exact (inferInstance))
  exact h113
private theorem fact52 : ¬(PreconnectedSpace (sp2)) :=
  have _h112 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition50
  have _h115 : Nonempty Bool := condition51
  propLogic106 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact53 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h118 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition50
  have _h119 : Nonempty Bool := condition51
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact54 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic56 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact55 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact56 : T1Space (sp2) :=
  propLogic53 _ _ _ fact6 Shared03.fact267 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact57 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic56 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic2 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact59 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic56 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact60 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic56 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact61 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact62 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic56 _ _ _ fact12 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact63 : ¬(DiscreteTopology (sp2)) :=
  propLogic56 _ _ _ fact13 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic56 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact65 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic53 _ _ _ fact15 Shared01.fact164 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact66 : ¬(ContractibleSpace (sp2)) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact67 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact68 : ¬(CompactSpace (sp2)) :=
  propLogic56 _ _ _ fact18 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact69 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact70 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic56 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic48 _ _ _ Shared01.fact174 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact72 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic58 _ _ _ Shared03.fact571 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h160 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition50
  have _h161 : Nonempty Bool := condition51
  propLogic150 _ _ _ fact4 Shared03.fact576 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact75 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic21 _ _ _ fact26 Shared02.fact235 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic93 _ _ _ Shared01.fact178 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact78 : SecondCountableTopology (sp2) :=
  propLogic53 _ _ _ fact29 Shared03.fact287 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic56 _ _ _ fact30 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h176 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h171 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact78 fact79 h176
  exact h171
private theorem fact81 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic53 _ _ _ fact32 Shared03.fact597 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact82 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic53 _ _ _ fact33 Shared03.fact598 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact83 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic53 _ _ _ fact34 Shared03.fact564 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact84 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic53 _ _ _ fact35 Shared03.fact599 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic53 _ _ _ fact36 Shared03.fact251 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic53 _ _ _ fact37 Shared03.fact291 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h191 : Nonempty Circle := condition0
  let : Nonempty Circle := h191
  have h190 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nonempty ℕ := by
  have h194 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h194
  have h193 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h194
    exact (inferInstance))
  exact h193
private theorem fact89 : ¬(PreconnectedSpace (sp1)) :=
  have _h192 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition87
  have _h195 : Nonempty ℕ := condition88
  propLogic106 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact90 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h198 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition87
  have _h199 : Nonempty ℕ := condition88
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact91 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact528 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact92 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic5 _ _ fact89 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact93 : T1Space (sp1) :=
  propLogic53 _ _ _ Shared03.fact539 Shared03.fact168 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact94 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact545 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact95 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic2 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact96 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact541 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact97 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact547 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact555 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact532 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact100 : ¬(DiscreteTopology (sp1)) :=
  propLogic56 _ _ _ Shared03.fact508 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact101 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact530 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact102 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic53 _ _ _ Shared03.fact515 Shared03.fact159 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact103 : ¬(ContractibleSpace (sp1)) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact104 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact105 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact155 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact106 : LocallyCompactSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact525 Shared03.fact146 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact107 : SigmaCompactSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact536 Shared02.fact401 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact108 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact309 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact109 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic58 _ _ _ Shared02.fact380 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h240 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition87
  have _h241 : Nonempty ℕ := condition88
  propLogic150 _ _ _ Shared03.fact528 Shared03.fact144 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact112 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic21 _ _ _ Shared03.fact497 Shared02.fact360 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact113 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact114 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic93 _ _ _ Shared00.fact141 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact115 : SecondCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared03.fact533 Shared03.fact474 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact116 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic56 _ _ _ Shared03.fact510 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h256 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h251 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact115 fact116 h256
  exact h251
private theorem fact118 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact507 Shared03.fact152 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact119 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact512 Shared03.fact157 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact120 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact505 Shared03.fact150 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact121 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact553 Shared03.fact186 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact122 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact494 Shared03.fact448 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact123 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact534 Shared03.fact175 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact124 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h270 : Nonempty Circle := condition0
  have _h271 : Nonempty ℕ := condition88
  propLogic106 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h274 : Nonempty Circle := condition0
  have _h275 : Nonempty ℕ := condition88
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact126 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared01.fact130 Shared03.fact144 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact127 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact128 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact538 Shared03.fact168 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact129 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact544 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic2 _ _ _ fact128 fact129 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact131 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact540 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact132 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact546 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact133 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact554 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact134 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared01.fact137 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact135 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact520 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact136 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact529 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact137 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact513 Shared03.fact159 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact138 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact139 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact140 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic48 _ _ _ Shared03.fact155 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact141 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact524 Shared03.fact146 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact142 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact535 Shared02.fact401 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact143 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared01.fact133 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact144 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared02.fact380 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h316 : Nontrivial Circle := condition23
  have _h317 : Nonempty ℕ := condition88
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact107 Shared02.fact405 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact147 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact495 Shared02.fact360 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact149 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic121 _ _ _ Shared01.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact150 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact502 Shared03.fact474 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact151 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact509 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h332 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h327 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact150 fact151 h332
  exact h327
private theorem fact153 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact498 Shared03.fact152 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact154 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact499 Shared03.fact157 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact155 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact504 Shared03.fact150 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact156 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact549 Shared03.fact186 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact493 Shared03.fact448 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact158 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact501 Shared03.fact175 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact159 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h346 : Nonempty Circle := condition0
  have _h347 : Nonempty Bool := condition51
  propLogic106 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact160 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h350 : Nonempty Circle := condition0
  have _h351 : Nonempty Bool := condition51
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact161 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared01.fact130 Shared03.fact576 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact159 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact163 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact538 Shared03.fact267 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact544 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact165 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic2 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact166 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact540 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact167 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact546 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact168 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared01.fact137 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact170 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact520 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact171 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact529 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact172 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact513 Shared01.fact164 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact173 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact174 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact175 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact489 Shared03.fact258 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact176 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact524 Shared03.fact281 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact177 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact535 Shared03.fact589 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared01.fact133 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact179 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic107 _ _ _ Shared03.fact571 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h392 : Nontrivial Circle := condition23
  have _h393 : Nonempty Bool := condition51
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact107 Shared02.fact236 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact180 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact182 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic33 _ _ _ Shared03.fact495 Shared02.fact235 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact184 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic91 _ _ _ Shared01.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact185 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ Shared03.fact489 Shared03.fact258 Shared03.fact519 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic66 _ _ _ Shared03.fact509 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact187 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact498 Shared03.fact597 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact188 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact499 Shared03.fact598 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact189 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact504 Shared03.fact564 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact190 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact549 Shared03.fact599 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact191 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact493 Shared03.fact251 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact192 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic94 _ _ _ Shared03.fact501 Shared03.fact291 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact193 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h420 : Nonempty Circle := condition0
  have _h421 : Nonempty ℕ := condition88
  propLogic48 _ _ _ Shared03.fact468 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact194 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h424 : Nonempty Circle := condition0
  have _h425 : Nonempty ℕ := condition88
  propLogic48 _ _ _ Shared01.fact51 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact195 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared01.fact130 Shared03.fact144 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact196 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic120 _ _ _ Shared01.fact123 Shared03.fact458 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact197 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h434 : Nonempty Circle := condition0
  have _h435 : Nonempty ℕ := condition88
  propLogic56 _ _ _ Shared03.fact544 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact199 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h438 : Nonempty Circle := condition0
  have _h439 : Nonempty ℕ := condition88
  propLogic56 _ _ _ Shared03.fact540 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact200 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h442 : Nonempty Circle := condition0
  have _h443 : Nonempty ℕ := condition88
  propLogic56 _ _ _ Shared03.fact546 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact201 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h446 : Nonempty Circle := condition0
  have _h447 : Nonempty ℕ := condition88
  propLogic56 _ _ _ Shared03.fact554 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact202 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h450 : Nonempty Circle := condition0
  have _h451 : Nonempty ℕ := condition88
  propLogic56 _ _ _ Shared01.fact137 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact203 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have _h454 : Nonempty ℕ := condition88
  propLogic88 _ _ Shared03.fact520 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact204 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h457 : Nonempty Circle := condition0
  have _h458 : Nonempty ℕ := condition88
  propLogic121 _ _ _ Shared03.fact529 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact205 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h461 : Nonempty Circle := condition0
  have _h462 : Nonempty ℕ := condition88
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact513 Shared03.fact137 Shared02.fact405 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact206 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic56 _ _ _ Shared01.fact108 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact207 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic121 _ _ _ Shared01.fact124 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact208 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h469 : Nonempty Circle := condition0
  have _h470 : Nonempty ℕ := condition88
  propLogic48 _ _ _ Shared03.fact155 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact209 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact524 Shared03.fact146 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact210 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact535 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic67 _ _ _ Shared01.fact133 Shared01.fact309 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic56 _ _ _ Shared03.fact521 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact213 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact518 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact214 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact517 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact215 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic151 _ _ _ _ _ Shared03.fact495 Shared03.fact131 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact216 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact516 Shared02.fact379 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h489 : Nonempty Circle := condition0
  have _h490 : Nonempty ℕ := condition88
  propLogic121 _ _ _ Shared01.fact136 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact218 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h493 : Nonempty Circle := condition0
  have _h494 : Nonempty ℕ := condition88
  propLogic125 _ _ _ _ _ Shared03.fact489 Shared03.fact519 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact219 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h497 : Nonempty Circle := condition0
  have _h498 : Nonempty ℕ := condition88
  propLogic121 _ _ _ Shared03.fact509 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact220 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact503 Shared00.fact140 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact221 : T1Space ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact538 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact222 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic72 _ _ _ _ _ fact210 fact220 fact221 fact205 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact223 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact504 Shared03.fact150 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact225 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact502 Shared03.fact474 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact226 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ Shared01.fact134 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
private theorem fact227 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have _h516 : Nonempty ℕ := condition88
  propLogic85 _ _ _ Shared03.fact131 fact226 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact228 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic20 _ _ _ _ fact225 fact227 fact224 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact229 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact493 Shared03.fact448 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact230 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact501 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact231 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h524 : Nonempty Circle := condition0
  have _h525 : Nonempty Bool := condition51
  propLogic65 _ _ _ Shared03.fact526 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h528 : Nonempty Circle := condition0
  have _h529 : Nonempty Bool := condition51
  propLogic65 _ _ _ Shared01.fact154 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact233 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared01.fact130 Shared03.fact576 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic116 _ _ _ Shared01.fact123 Shared03.fact273 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact235 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact236 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h538 : Nonempty Circle := condition0
  have _h539 : Nonempty Bool := condition51
  propLogic66 _ _ _ Shared03.fact544 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact237 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h542 : Nonempty Circle := condition0
  have _h543 : Nonempty Bool := condition51
  propLogic66 _ _ _ Shared03.fact540 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact238 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h546 : Nonempty Circle := condition0
  have _h547 : Nonempty Bool := condition51
  propLogic66 _ _ _ Shared03.fact546 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact239 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h550 : Nonempty Circle := condition0
  have _h551 : Nonempty Bool := condition51
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h554 : Nonempty Circle := condition0
  have _h555 : Nonempty Bool := condition51
  propLogic66 _ _ _ Shared01.fact137 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact241 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have _h558 : Nonempty Bool := condition51
  propLogic88 _ _ Shared03.fact520 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h561 : Nonempty Circle := condition0
  have _h562 : Nonempty Bool := condition51
  propLogic91 _ _ _ Shared03.fact529 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact243 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h565 : Nonempty Circle := condition0
  have _h566 : Nonempty Bool := condition51
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact513 Shared01.fact156 Shared02.fact236 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact244 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic66 _ _ _ Shared01.fact108 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic91 _ _ _ Shared01.fact124 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact246 : CompactSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact489 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact247 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact524 Shared03.fact281 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact248 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact535 Shared03.fact589 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic90 _ _ _ Shared01.fact133 Shared01.fact174 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic66 _ _ _ Shared03.fact521 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact251 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact518 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact252 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact517 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact253 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic86 _ _ _ _ _ Shared03.fact495 Shared03.fact250 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact254 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact516 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h591 : Nonempty Circle := condition0
  have _h592 : Nonempty Bool := condition51
  propLogic91 _ _ _ Shared01.fact136 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact256 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h595 : Nonempty Circle := condition0
  have _h596 : Nonempty Bool := condition51
  propLogic148 _ _ _ _ _ Shared03.fact489 Shared03.fact519 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h599 : Nonempty Circle := condition0
  have _h600 : Nonempty Bool := condition51
  propLogic91 _ _ _ Shared03.fact509 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact258 : RegularSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact503 Shared03.fact284 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact259 : T1Space ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact538 Shared03.fact267 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact260 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic72 _ _ _ _ _ fact248 fact258 fact259 fact243 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact261 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic6 _ _ fact260 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact262 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact504 Shared03.fact564 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact263 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact502 Shared03.fact287 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact264 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have _h616 : Nonempty Bool := condition51
  propLogic85 _ _ _ Shared03.fact250 fact226 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic20 _ _ _ _ fact263 fact264 fact262 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact493 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact267 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic33 _ _ _ Shared03.fact501 Shared03.fact291 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact268 : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogic40 _ _ _ Shared03.fact537 Shared03.fact544 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Circle)))
private theorem fact269 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition270 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h630 : Nonempty ℕ := condition88
  let : Nonempty ℕ := h630
  have h629 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h629
private theorem fact271 : ¬(PreconnectedSpace (sp0)) :=
  have _h628 : Nonempty (ℕ → Bool) := condition38
  have _h631 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition270
  propLogic106 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h634 : Nonempty (ℕ → Bool) := condition38
  have _h635 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition270
  propLogic106 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact273 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic152 _ _ _ Shared03.fact527 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact274 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact275 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact276 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic153 _ _ _ Shared02.fact242 Shared00.fact358 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact277 : TotallyDisconnectedSpace (sp0) :=
  propLogic153 _ _ _ Shared02.fact237 Shared00.fact355 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact278 : TotallySeparatedSpace (sp0) :=
  propLogic153 _ _ _ Shared00.fact66 Shared00.fact361 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact279 : ZeroDimensionalSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact261 Shared00.fact334 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact280 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic152 _ _ _ Shared03.fact531 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact281 : ¬(DiscreteTopology (sp0)) :=
  propLogic152 _ _ _ Shared03.fact274 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact282 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic153 _ _ _ Shared00.fact52 Shared00.fact349 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact283 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic153 _ _ _ Shared03.fact514 Shared00.fact331 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact284 : ¬(ContractibleSpace (sp0)) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact285 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact286 : ¬(CompactSpace (sp0)) :=
  propLogic154 _ _ _ Shared00.fact311 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact287 : LocallyCompactSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact282 Shared00.fact342 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact288 : SigmaCompactSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact294 Shared00.fact354 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact289 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic152 _ _ _ Shared02.fact224 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact290 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic155 _ _ _ Shared00.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic156 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact274 Shared00.fact332 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic149 _ _ _ _ _ _ _ Shared03.fact288 Shared00.fact335 Shared00.fact350 Shared00.fact326 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact295 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic157 _ _ _ Shared02.fact227 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact296 : SecondCountableTopology (sp0) :=
  propLogic153 _ _ _ Shared03.fact288 Shared00.fact335 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact297 : T1Space (sp0) :=
  propLogic153 _ _ _ Shared03.fact268 Shared00.fact337 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h688 : (ZeroDimensionalSpace (sp0)) → (SecondCountableTopology (sp0)) → (T1Space (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp0
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp0) := h1
      let : SecondCountableTopology (sp0) := h2
      let : T1Space (sp0) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder)
    have h683 : ∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder := propLogic61 (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) (T1Space (sp0)) (ZeroDimensionalSpace (sp0)) fact279 fact296 fact297 h688
    exact h683
private theorem fact299 : TopologyByExample.EmbeddableInRealLine (sp0) :=
  propLogic153 _ _ _ Shared03.fact254 Shared00.fact327 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact300 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact506 Shared00.fact324 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact301 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact511 Shared00.fact329 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact302 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact255 Shared00.fact322 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact303 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact552 Shared00.fact363 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact304 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact252 Shared00.fact320 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact305 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic153 _ _ _ Shared03.fact292 Shared00.fact352 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact306 : TotallyDisconnectedSpace (sp3) :=
  propLogic94 _ _ _ Shared02.fact237 Shared03.fact170 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact307 : ¬(DiscreteTopology (sp3)) :=
  propLogic66 _ _ _ Shared03.fact274 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact308 : ¬(PreconnectedSpace (sp3)) :=
  propLogic108 _ _ _ fact306 fact307 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h711 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint (ℕ)
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h710 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic158 (CompactSpace (OnePoint (ℕ))) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact259 Shared03.fact130 Shared03.fact550 Shared03.fact165 h711
    exact h710
private theorem fact310 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic159 _ _ _ Shared01.fact154 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact311 : ¬(LocallyPathConnectedSpace (sp3)) :=
  propLogic66 _ _ _ fact310 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) := by
  have h716 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp3)) → (LocallyPathConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp3) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp3))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp3))
  have h709 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) := propLogic73 (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (LocallyPathConnectedSpace (sp3)) (TopologyByExample.PathPreconnectedSpace (sp3)) fact309 fact311 h716
  exact h709
private theorem fact313 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact527 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact314 : CompactSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact259 Shared03.fact130 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact315 : NormalSpace (ℕ → Bool) :=
  propLogic6 _ _ Shared03.fact551 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact316 : NormalSpace (sp3) :=
  propLogic94 _ _ _ fact315 Shared03.fact172 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact317 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic4 _ _ Shared03.fact526 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
private theorem fact318 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic3 _ _ fact317 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
private theorem fact319 : ¬(TopologyByExample.StronglyConnectedSpace (sp3)) :=
  propLogic91 _ _ _ fact318 («conditional_rule.sum-strongly-connected-summands» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact320 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic160 _ _ _ _ fact314 fact316 fact319 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp3)))
private theorem fact321 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact322 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic94 _ _ _ Shared02.fact242 Shared03.fact180 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact323 : TotallySeparatedSpace (sp3) :=
  propLogic94 _ _ _ Shared00.fact66 Shared03.fact183 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact324 : ZeroDimensionalSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact261 Shared03.fact182 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact325 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact531 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact326 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic94 _ _ _ Shared00.fact52 Shared03.fact173 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact327 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic94 _ _ _ Shared03.fact514 Shared03.fact160 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact328 : ¬(ContractibleSpace (sp3)) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact329 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact330 : LocallyCompactSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact282 Shared03.fact167 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact331 : SigmaCompactSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact294 Shared03.fact177 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact332 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact224 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact333 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic107 _ _ _ Shared03.fact164 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact334 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact274 Shared03.fact164 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact335 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact336 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic149 _ _ _ _ _ _ _ Shared03.fact288 Shared03.fact139 Shared03.fact162 Shared03.fact156 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact337 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact338 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact227 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact339 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic94 _ _ _ Shared03.fact254 Shared03.fact138 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact340 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact506 Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact341 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact511 Shared03.fact158 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact342 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact255 Shared03.fact151 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact343 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact552 Shared03.fact187 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact344 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact252 Shared03.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact345 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic94 _ _ _ Shared03.fact292 Shared03.fact176 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact346 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ Shared02.fact354 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact347 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic116 _ _ _ Shared00.fact41 Shared00.fact126 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact348 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic39 _ _ _ Shared02.fact389 fact347 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact349 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ Shared02.fact242 Shared01.fact93 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact350 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ Shared00.fact66 Shared02.fact404 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact351 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic66 _ _ _ Shared03.fact531 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact352 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic94 _ _ _ Shared00.fact52 Shared01.fact86 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact353 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h798 : Nonempty (ℕ → Bool) := condition38
  have _h799 : Nonempty ℕ := condition88
  propLogic139 _ _ _ Shared03.fact527 Shared03.fact144 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact354 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact353 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact355 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact356 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic91 _ _ _ Shared02.fact227 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact357 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h808 : Nonempty (ℕ → Bool) := condition38
  have _h809 : Nonempty ℕ := condition88
  propLogic66 _ _ _ Shared00.fact12 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact358 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h812 : Nonempty (ℕ → Bool) := condition38
  have _h813 : Nonempty ℕ := condition88
  propLogic66 _ _ _ Shared00.fact14 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact359 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic116 _ _ _ Shared00.fact60 Shared03.fact458 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact360 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact361 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ Shared00.fact66 Shared02.fact404 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact362 : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ Shared00.fact52 Shared01.fact86 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact363 : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic66 _ _ _ Shared00.fact15 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact364 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogic91 _ _ _ Shared00.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact365 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ Shared03.fact272 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact366 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic6 _ _ Shared02.fact223 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact367 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ fact366 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact368 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogic33 _ _ _ Shared02.fact223 Shared02.fact379 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact369 : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogic5 _ _ Shared00.fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → Bool)))
private theorem fact370 : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogic39 _ _ _ Shared03.fact268 Shared00.fact41 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := (ℕ → Bool)))
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact2, fact3, fact4, fact5, fact8, fact7, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact24, fact25, fact26, fact27, fact28, fact31, fact30, fact32, fact33, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact8) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_false fact31) (dec_false fact30) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact36, fact37⟩, realises142⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact39, fact40, Shared03.fact528, fact41, fact42, Shared03.fact545, Shared03.fact541, Shared03.fact547, Shared03.fact555, Shared03.fact532, Shared03.fact508, Shared03.fact530, Shared03.fact515, fact43, fact44, Shared03.fact490, Shared03.fact525, Shared03.fact536, fact45, Shared03.fact522, fact46, fact47, Shared03.fact497, fact48, fact49, Shared03.fact523, Shared03.fact510, Shared03.fact507, Shared03.fact512, Shared03.fact505, Shared03.fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact39) (dec_false fact40) (dec_false Shared03.fact528) (dec_false fact41) (dec_false fact42) (dec_false Shared03.fact545) (dec_false Shared03.fact541) (dec_false Shared03.fact547) (dec_false Shared03.fact555) (dec_false Shared03.fact532) (dec_false Shared03.fact508) (dec_false Shared03.fact530) (dec_true Shared03.fact515) (dec_false fact43) (dec_false fact44) (dec_true Shared03.fact490) (dec_true Shared03.fact525) (dec_true Shared03.fact536) (dec_false fact45) (dec_false Shared03.fact522) (dec_false fact46) (dec_false fact47) (dec_true Shared03.fact497) (dec_false fact48) (dec_false fact49) (dec_false Shared03.fact523) (dec_false Shared03.fact510) (dec_true Shared03.fact507) (dec_true Shared03.fact512) (dec_true Shared03.fact505) (dec_true Shared03.fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared03.fact494, Shared03.fact534⟩, realises144⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact52, fact53, fact54, fact55, fact58, fact57, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact80, fact79, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact79) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_true fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact85, fact86⟩, realises145⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact89, fact90, fact91, fact92, fact95, fact94, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact117, fact116, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact95) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact117) (dec_false fact116) (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact122, fact123⟩, realises146⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact124, fact125, fact126, fact127, fact130, fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact152, fact151, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact130) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact152) (dec_false fact151) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact157, fact158⟩, realises147⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact159, fact160, fact161, fact162, fact165, fact164, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact165) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_true fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact191, fact192⟩, realises149⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact222, fact223, fact224, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact222) (dec_true fact223) (dec_true fact224) (dec_true fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact229, fact230⟩, realises151⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact260, fact261, fact262, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact266, fact267⟩, realises152⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared01.fact107, Shared01.fact106, Shared01.fact130, fact268, fact269, Shared03.fact544, Shared03.fact540, Shared03.fact546, Shared03.fact554, Shared01.fact137, Shared03.fact520, Shared03.fact529, Shared03.fact513, Shared01.fact108, Shared01.fact124, Shared03.fact489, Shared03.fact524, Shared03.fact535, Shared01.fact133, Shared03.fact521, Shared03.fact518, Shared03.fact517, Shared03.fact495, Shared03.fact516, Shared01.fact136, Shared03.fact519, Shared03.fact509, Shared03.fact498, Shared03.fact499, Shared03.fact504, Shared03.fact549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared01.fact107) (dec_true Shared01.fact106) (dec_true Shared01.fact130) (dec_false fact268) (dec_false fact269) (dec_false Shared03.fact544) (dec_false Shared03.fact540) (dec_false Shared03.fact546) (dec_false Shared03.fact554) (dec_false Shared01.fact137) (dec_false Shared03.fact520) (dec_false Shared03.fact529) (dec_true Shared03.fact513) (dec_false Shared01.fact108) (dec_false Shared01.fact124) (dec_true Shared03.fact489) (dec_true Shared03.fact524) (dec_true Shared03.fact535) (dec_false Shared01.fact133) (dec_false Shared03.fact521) (dec_true Shared03.fact518) (dec_true Shared03.fact517) (dec_true Shared03.fact495) (dec_true Shared03.fact516) (dec_false Shared01.fact136) (dec_false Shared03.fact519) (dec_false Shared03.fact509) (dec_true Shared03.fact498) (dec_true Shared03.fact499) (dec_true Shared03.fact504) (dec_true Shared03.fact549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared03.fact493, Shared03.fact501⟩, realises153⟩
-- 0000011110011000110100000111111: sum(cantor-set, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact298, fact299, fact300, fact301, fact302, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  Core.mk_realises 2114656736 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact304, fact305⟩, realises170⟩
-- 0000011110011001110100000111111: sum(cantor-set, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) := ⟨fact308, fact312, fact313, fact320, fact321, fact322, fact306, fact323, fact324, fact325, fact307, fact326, fact327, fact328, fact329, fact314, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact309, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  Core.mk_realises 2114689504 (dec_false fact308) (dec_false fact312) (dec_false fact313) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact306) (dec_true fact323) (dec_true fact324) (dec_false fact325) (dec_false fact307) (dec_true fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact314) (dec_true fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact309) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (ℕ))), inferInstance, ⟨fact344, fact345⟩, realises174⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨Shared02.fact354, Shared02.fact355, Shared02.fact397, fact346, fact348, fact349, Shared02.fact406, fact350, Shared02.fact383, fact351, Shared02.fact369, fact352, Shared02.fact377, Shared02.fact356, Shared02.fact374, Shared02.fact350, Shared02.fact396, Shared02.fact402, Shared02.fact398, Shared02.fact381, fact353, fact354, Shared02.fact361, fact355, fact356, Shared02.fact390, Shared02.fact370, Shared02.fact368, Shared02.fact373, Shared02.fact364, Shared02.fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false Shared02.fact354) (dec_false Shared02.fact355) (dec_false Shared02.fact397) (dec_false fact346) (dec_false fact348) (dec_true fact349) (dec_true Shared02.fact406) (dec_true fact350) (dec_true Shared02.fact383) (dec_false fact351) (dec_false Shared02.fact369) (dec_true fact352) (dec_true Shared02.fact377) (dec_false Shared02.fact356) (dec_false Shared02.fact374) (dec_false Shared02.fact350) (dec_true Shared02.fact396) (dec_true Shared02.fact402) (dec_false Shared02.fact398) (dec_true Shared02.fact381) (dec_false fact353) (dec_false fact354) (dec_true Shared02.fact361) (dec_false fact355) (dec_false fact356) (dec_true Shared02.fact390) (dec_true Shared02.fact370) (dec_true Shared02.fact368) (dec_true Shared02.fact373) (dec_true Shared02.fact364) (dec_true Shared02.fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨Shared02.fact352, Shared02.fact400⟩, realises180⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨fact357, fact358, Shared01.fact301, fact359, fact360, Shared01.fact322, Shared01.fact320, fact361, Shared01.fact285, Shared01.fact314, Shared01.fact287, fact362, Shared01.fact293, fact363, fact364, Shared01.fact264, Shared01.fact299, Shared01.fact318, Shared01.fact310, Shared01.fact294, fact365, fact367, Shared01.fact278, fact368, Shared01.fact312, Shared01.fact295, Shared01.fact290, Shared01.fact286, Shared01.fact291, Shared01.fact282, Shared01.fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false fact357) (dec_false fact358) (dec_false Shared01.fact301) (dec_false fact359) (dec_false fact360) (dec_true Shared01.fact322) (dec_true Shared01.fact320) (dec_true fact361) (dec_true Shared01.fact285) (dec_false Shared01.fact314) (dec_false Shared01.fact287) (dec_true fact362) (dec_true Shared01.fact293) (dec_false fact363) (dec_false fact364) (dec_false Shared01.fact264) (dec_true Shared01.fact299) (dec_true Shared01.fact318) (dec_false Shared01.fact310) (dec_false Shared01.fact294) (dec_true fact365) (dec_true fact367) (dec_true Shared01.fact278) (dec_true fact368) (dec_false Shared01.fact312) (dec_true Shared01.fact295) (dec_true Shared01.fact290) (dec_true Shared01.fact286) (dec_true Shared01.fact291) (dec_true Shared01.fact282) (dec_true Shared01.fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨Shared01.fact266, Shared01.fact316⟩, realises183⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨Shared00.fact12, Shared00.fact14, Shared03.fact527, fact369, fact370, Shared02.fact242, Shared02.fact237, Shared00.fact66, Shared03.fact261, Shared03.fact531, Shared03.fact274, Shared00.fact52, Shared03.fact514, Shared00.fact15, Shared00.fact38, Shared03.fact259, Shared03.fact282, Shared03.fact294, Shared02.fact224, Shared03.fact275, Shared03.fact272, fact366, Shared03.fact496, Shared02.fact223, Shared02.fact227, Shared03.fact550, Shared03.fact254, Shared03.fact506, Shared03.fact511, Shared03.fact255, Shared03.fact552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false Shared00.fact12) (dec_false Shared00.fact14) (dec_false Shared03.fact527) (dec_false fact369) (dec_false fact370) (dec_true Shared02.fact242) (dec_true Shared02.fact237) (dec_true Shared00.fact66) (dec_true Shared03.fact261) (dec_false Shared03.fact531) (dec_false Shared03.fact274) (dec_true Shared00.fact52) (dec_true Shared03.fact514) (dec_false Shared00.fact15) (dec_false Shared00.fact38) (dec_true Shared03.fact259) (dec_true Shared03.fact282) (dec_true Shared03.fact294) (dec_false Shared02.fact224) (dec_false Shared03.fact275) (dec_true Shared03.fact272) (dec_true fact366) (dec_true Shared03.fact496) (dec_true Shared02.fact223) (dec_false Shared02.fact227) (dec_true Shared03.fact550) (dec_true Shared03.fact254) (dec_true Shared03.fact506) (dec_true Shared03.fact511) (dec_true Shared03.fact255) (dec_true Shared03.fact552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared03.fact252, Shared03.fact292⟩, realises185⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
