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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.PolishSpacesExamples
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
  propLogic48 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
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
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact2 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact55 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact3 : T1Space (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact74 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact4 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact5 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic103 _ _ Shared01.fact37 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact6 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic39 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact7 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic64 _ _ _ fact6 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact8 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic64 _ _ _ fact7 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact9 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic62 _ _ _ Shared02.fact168 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact184 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact13 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact178 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact185 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact15 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact187 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact182 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact17 : ¬(DiscreteTopology (sp0)) :=
  propLogic62 _ _ _ Shared02.fact167 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact18 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact179 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact19 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact21 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact22 : ¬(CompactSpace (sp0)) :=
  propLogic64 _ _ _ fact21 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact23 : RegularSpace (OnePoint (ℕ)) :=
  propLogic168 _ _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact24 : RegularSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact23 Shared01.fact69 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact25 : RegularSpace (sp0) :=
  propLogic63 _ _ _ fact24 Shared02.fact151 («conditional_rule.sum-regular» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact26 : CompactSpace (OnePoint (ℕ)) :=
  propLogic149 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact27 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact28 : WeaklyLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact27 Shared01.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact29 : WeaklyLocallyCompactSpace (sp0) :=
  propLogic63 _ _ _ fact28 Shared02.fact154 («conditional_rule.sum-weakly-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact30 : LocallyCompactSpace (sp0) :=
  propLogic1 _ _ _ fact25 fact29 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp0)))
private theorem fact31 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact32 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact31 Shared01.fact72 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact33 : SigmaCompactSpace (sp0) :=
  propLogic63 _ _ _ fact32 Shared02.fact176 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact177 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact35 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact36 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic134 _ _ _ fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact37 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact4 Shared01.fact67 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h88 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h88
  have h87 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h88
    exact (inferInstance))
  let : Nonempty ℕ := h87
  have _h86 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h89 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  propLogic180 _ _ _ _ _ _ _ _ _ _ _ fact37 Shared02.fact159 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact40 : Countable (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact39 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h100 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h99 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic143 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact39 Shared01.fact35 h100
    exact h99
private theorem fact42 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic131 _ _ Shared01.fact47 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h103 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h98 : FirstCountableTopology (OnePoint (ℕ)) := propLogic33 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact41 fact42 h103
    exact h98
private theorem fact44 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact45 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact44 Shared01.fact71 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact46 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact2 Shared01.fact55 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact47 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic64 _ _ _ fact5 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic163 _ _ _ _ _ _ _ fact45 Shared02.fact163 fact46 fact47 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact50 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic73 _ _ _ Shared02.fact181 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact51 : SecondCountableTopology (sp0) :=
  propLogic63 _ _ _ fact45 Shared02.fact163 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic62 _ _ _ Shared02.fact169 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h120 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h115 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact51 fact52 h120
  exact h115
private theorem fact54 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact165 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact55 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic146 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact52 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact56 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact55 Shared01.fact52 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact57 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic63 _ _ _ fact56 Shared02.fact161 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact58 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic147 _ _ Shared01.fact50 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact59 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact58 Shared01.fact50 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact60 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic63 _ _ _ fact59 Shared02.fact164 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact61 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic148 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact76 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact62 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact61 Shared01.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact63 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic63 _ _ _ fact62 Shared02.fact186 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact64 : T2Space (OnePoint (ℕ)) :=
  propLogic150 _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact65 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact58 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact66 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ _ _ _ fact26 fact64 fact65 fact2 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact67 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact66 fact42 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact67 fact27 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact68 Shared01.fact38 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic63 _ _ _ fact69 Shared02.fact155 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact71 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact46 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact72 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact71 Shared01.fact46 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact73 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic63 _ _ _ fact72 Shared02.fact183 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact74 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared02.fact175 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact75 : T1Space (sp1) :=
  propLogic63 _ _ _ fact3 fact74 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact76 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic173 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact77 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic174 _ _ _ fact2 fact76 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact78 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic134 _ _ _ fact77 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact79 : ¬(DiscreteTopology (sp1)) :=
  propLogic64 _ _ _ fact5 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact80 : ¬(Subsingleton (sp1)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact81 : ¬(PreconnectedSpace (sp1)) :=
  propLogic193 _ _ _ _ fact75 fact78 fact80 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp1)))
private theorem fact82 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact83 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact6 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact184 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact85 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic27 _ _ _ fact75 fact84 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact86 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic62 _ _ _ Shared02.fact168 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact87 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact88 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact178 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact185 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact187 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact182 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact92 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact179 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact93 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact82 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact95 : CompactSpace (sp1) :=
  propLogic63 _ _ _ fact26 Shared02.fact148 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact96 : RegularSpace (sp1) :=
  propLogic63 _ _ _ fact23 Shared02.fact151 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact97 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic63 _ _ _ fact27 Shared02.fact154 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact98 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact99 : SigmaCompactSpace (sp1) :=
  propLogic63 _ _ _ fact31 Shared02.fact176 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact100 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact76 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact101 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ _ _ fact77 Shared02.fact167 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact102 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact103 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic163 _ _ _ _ _ _ _ fact44 Shared02.fact163 fact2 fact5 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact104 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact102 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact105 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic175 _ _ _ _ fact2 fact3 fact5 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic94 _ _ _ fact105 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact107 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic77 _ _ _ _ _ fact26 Shared02.fact148 Shared02.fact172 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact108 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic62 _ _ _ Shared02.fact169 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact109 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact165 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact55 Shared02.fact161 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact111 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact58 Shared02.fact164 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact112 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact61 Shared02.fact186 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic63 _ _ _ fact68 Shared02.fact155 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact114 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic63 _ _ _ fact71 Shared02.fact183 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact115 : ¬(PreconnectedSpace (sp2)) :=
  have _h244 : Nonempty (ℕ → Bool) := inferInstance
  have _h245 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact116 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h248 : Nonempty (ℕ → Bool) := inferInstance
  have _h249 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact117 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic61 _ _ _ Shared02.fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact118 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic49 _ _ _ fact117 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact119 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact115 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact120 : T1Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact39 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact121 : T1Space (sp2) :=
  propLogic52 _ _ _ fact120 Shared03.fact154 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact122 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact173 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic27 _ _ _ fact121 fact122 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact124 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact172 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact125 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact165 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact127 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact128 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic49 _ _ _ fact127 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact129 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact130 : ¬(DiscreteTopology (sp2)) :=
  propLogic49 _ _ _ fact129 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact131 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact169 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact132 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact133 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact134 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic52 _ _ _ fact133 Shared03.fact161 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact135 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact116 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact136 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact137 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact138 : CompactSpace (sp2) :=
  propLogic52 _ _ _ fact137 Shared03.fact141 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact139 : RegularSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact140 : RegularSpace (sp2) :=
  propLogic52 _ _ _ fact139 Shared03.fact160 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact141 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact142 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic52 _ _ _ fact141 Shared03.fact171 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact143 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact144 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact145 : SigmaCompactSpace (sp2) :=
  propLogic52 _ _ _ fact144 Shared03.fact159 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact146 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact38 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact147 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact4 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact148 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact149 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact150 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact146 fact148 fact144 fact149 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact151 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic49 _ _ _ fact150 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact152 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact25 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact153 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact152 fact129 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ Shared03.fact147 Shared03.fact154 Shared03.fact157 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic55 _ _ _ fact153 fact154 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact156 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact30 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h328 : Nonempty (ℕ → Bool) := inferInstance
  have _h329 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ fact156 Shared03.fact147 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact159 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact35 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h336 : Nonempty (ℕ → Bool) := inferInstance
  have _h337 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ fact159 Shared03.fact155 fact156 Shared03.fact147 Shared03.fact158 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact158 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact162 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact41 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact163 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact34 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact164 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ _ _ fact162 fact147 fact163 fact129 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact165 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic58 _ _ _ fact164 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact166 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic214 _ _ _ _ _ fact137 Shared03.fact141 Shared03.fact151 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact167 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic50 _ _ _ Shared03.fact150 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact168 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact169 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic52 _ _ _ fact168 Shared03.fact162 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact170 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact171 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic52 _ _ _ fact170 Shared03.fact163 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact173 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic52 _ _ _ fact172 Shared03.fact164 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact174 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h368 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h367 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact174 h368
    exact h367
private theorem fact176 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact163 fact175 fact172 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic52 _ _ _ fact176 Shared03.fact175 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact178 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic52 _ _ _ fact147 Shared03.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact179 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic52 _ _ _ fact159 Shared03.fact155 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact180 : ¬(PreconnectedSpace (sp3)) :=
  have _h376 : Nonempty Unit := inferInstance
  have _h377 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact181 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h380 : Nonempty Unit := inferInstance
  have _h381 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact182 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact183 : LocallyConnectedSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact95 fact182 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact184 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact180 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact185 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact186 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic50 _ _ _ fact185 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact187 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact188 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact189 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact190 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact191 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h398 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact192 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic20 _ _ _ fact189 fact191 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact193 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact192 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact194 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact195 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact194 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact196 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact194 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic50 _ _ _ fact196 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact198 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact199 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact200 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact201 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact202 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact203 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact204 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact205 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact206 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic44 _ _ _ _ fact202 fact204 fact205 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ fact206 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact208 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact209 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact185 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact210 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic29 _ _ _ _ _ fact198 fact203 fact208 fact209 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact211 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic50 _ _ _ fact210 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact212 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact213 : ¬(DiscreteTopology (sp3)) :=
  propLogic50 _ _ _ fact212 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact214 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic18 _ _ _ _ fact198 fact203 fact194 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact215 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic50 _ _ _ fact214 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact216 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact181 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact217 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact180 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact218 : CompactSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact81 fact198 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact219 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact220 : RegularSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact100 fact219 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact221 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact222 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact108 fact221 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact223 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact220 fact222 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact224 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact225 : SigmaCompactSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact103 fact224 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic49 _ _ _ Shared02.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact227 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic139 _ _ _ Shared02.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact228 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact229 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact228 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact230 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h469 : Nonempty Unit := inferInstance
  have _h470 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 fact229 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact231 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact232 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact233 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact234 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic28 _ _ _ _ _ fact233 fact204 fact232 fact191 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact235 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h479 : Nonempty Unit := inferInstance
  have _h480 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact102 fact232 Shared02.fact106 fact229 fact234 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact236 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact231 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact237 : TopologyByExample.RigidSpace (sp3) :=
  have _h485 : Nonempty Unit := inferInstance
  have _h486 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 fact229 Shared02.fact98 fact233 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h490 : (SecondCountableTopology TopologyByExample.RigidHilbertCube) → (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidHilbertCube := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
  have h489 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact202 fact205 h490
  exact h489
private theorem fact239 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic214 _ _ _ _ _ Shared02.fact81 fact198 fact238 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact240 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic50 _ _ _ fact205 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact241 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact242 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact243 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact244 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic25 _ _ _ _ fact202 fact242 fact243 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact245 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic26 _ _ _ _ fact202 fact219 fact244 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact246 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact245 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact247 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic50 _ _ _ fact246 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact248 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ fact245 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact249 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ fact244 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact250 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ fact243 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact251 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact200 fact221 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact252 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact84 fact251 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact253 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic52 _ _ _ Shared02.fact102 fact232 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact254 : ¬(PreconnectedSpace (sp6)) :=
  have _h519 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h521 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h521
  have _h520 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h521
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact43 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact255 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h524 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h526 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h526
  have _h525 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h526
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact44 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact256 : LocallyConnectedSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact167 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact257 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact157 Shared01.fact42 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact258 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h535 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  have _h536 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h537
    exact (inferInstance))
  propLogic64 _ _ _ Shared03.fact173 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact260 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h540 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h542 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h542
  have _h541 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h542
    exact (inferInstance))
  propLogic64 _ _ _ Shared03.fact172 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact261 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h545 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h547 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h547
  have _h546 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h547
    exact (inferInstance))
  propLogic64 _ _ _ Shared03.fact174 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h550 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h552 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h552
  have _h551 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h552
    exact (inferInstance))
  propLogic64 _ _ _ Shared03.fact165 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact263 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h555 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h557 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h557
  have _h556 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h557
    exact (inferInstance))
  propLogic64 _ _ _ Shared03.fact170 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact264 : ¬(DiscreteTopology (sp6)) :=
  have h561 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h561
  have _h560 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h561
    exact (inferInstance))
  propLogic93 _ _ Shared03.fact166 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact265 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h564 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h566 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h566
  have _h565 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h566
    exact (inferInstance))
  propLogic94 _ _ _ Shared03.fact169 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact266 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h569 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h571 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h571
  have _h570 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h571
    exact (inferInstance))
  propLogic106 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact161 Shared01.fact39 Shared01.fact67 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact267 : ¬(ContractibleSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact45 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact268 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic73 _ _ _ Shared01.fact53 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact269 : ¬(CompactSpace (sp6)) :=
  have _h578 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h580 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h580
  have _h579 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h580
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact270 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ _ Shared03.fact160 Shared03.fact171 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact271 : LocallyCompactSpace (sp6) :=
  propLogic1 _ _ _ fact270 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact272 : SigmaCompactSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact159 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact273 : BaireSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared03.fact142 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidDendrite)))
private theorem fact274 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  propLogic16 _ _ _ _ _ Shared03.fact148 fact273 Shared03.fact159 fact274 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidDendrite)))
private theorem fact276 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic69 _ _ _ fact275 Shared01.fact63 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact277 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic64 _ _ _ fact154 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ _ Shared03.fact153 Shared03.fact157 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact279 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h599 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h601 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h601
  have _h600 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h601
    exact (inferInstance))
  propLogic233 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact147 fact278 Shared01.fact67 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact280 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact281 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h606 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h608 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h608
  have _h607 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h608
    exact (inferInstance))
  propLogic234 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact147 Shared03.fact149 fact278 Shared01.fact67 Shared01.fact46 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact282 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact280 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact283 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h613 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h615 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h615
  have _h614 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h615
    exact (inferInstance))
  propLogic73 _ _ _ Shared01.fact70 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact284 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h618 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h620 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h620
  have _h619 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h620
    exact (inferInstance))
  propLogic97 _ _ _ _ _ Shared03.fact141 Shared03.fact151 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact285 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h623 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h625
  have _h624 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h625
    exact (inferInstance))
  propLogic94 _ _ _ Shared03.fact150 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact286 : RegularSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact160 Shared01.fact69 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact287 : T1Space (sp6) :=
  propLogic1 _ _ _ Shared03.fact154 Shared01.fact74 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact288 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic3 _ _ _ _ _ fact272 fact286 fact287 fact266 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact289 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact290 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact164 Shared01.fact50 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact291 : SecondCountableTopology (sp6) :=
  propLogic1 _ _ _ Shared03.fact149 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact292 : CompletelyNormalSpace (sp6) :=
  have h642 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h642
  have _h641 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h642
    exact (inferInstance))
  propLogic60 _ _ _ Shared01.fact35 Shared03.fact145 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic12 _ _ _ _ fact291 fact292 fact290 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact142 Shared01.fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact295 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact155 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact296 : ¬(PreconnectedSpace (sp7)) :=
  have _h650 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h652 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h652
  have _h651 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h652
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact297 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h655 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h657 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h657
  have _h656 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h657
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact298 : LocallyConnectedSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact167 Shared01.fact61 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic14 _ _ fact296 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact300 : T1Space (sp7) :=
  propLogic63 _ _ _ Shared03.fact154 Shared01.fact74 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact173 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact302 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic27 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact303 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact172 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact304 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact165 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact306 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact170 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact307 : ¬(DiscreteTopology (sp7)) :=
  propLogic64 _ _ _ Shared03.fact166 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact308 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact169 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact309 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic63 _ _ _ Shared03.fact161 Shared01.fact54 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact310 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact297 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact311 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact312 : ¬(CompactSpace (sp7)) :=
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact313 : RegularSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact160 Shared01.fact69 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact314 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact171 Shared01.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact315 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact313 fact314 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact316 : SigmaCompactSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact159 Shared01.fact72 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact317 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic62 _ _ _ Shared01.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact318 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic74 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact319 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h702 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h704 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h704
  have _h703 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h704
    exact (inferInstance))
  propLogic70 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact147 Shared01.fact67 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact320 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact319 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact321 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h709 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h711 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h711
  have _h710 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h711
    exact (inferInstance))
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact155 Shared01.fact46 Shared03.fact147 Shared01.fact67 Shared03.fact158 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact322 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact320 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact323 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic73 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact324 : SecondCountableTopology (sp7) :=
  propLogic63 _ _ _ Shared03.fact149 Shared01.fact71 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact325 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic64 _ _ _ Shared03.fact150 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h722 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h717 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact324 fact325 h722
  exact h717
private theorem fact327 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact162 Shared01.fact51 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact328 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact163 Shared01.fact52 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact329 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact164 Shared01.fact50 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact330 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact175 Shared01.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact331 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact142 Shared01.fact38 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact332 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic63 _ _ _ Shared03.fact155 Shared01.fact46 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact333 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h737 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h737
  have _h736 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h737
    exact (inferInstance))
  have _h738 : Nonempty unitInterval := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact334 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h742 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h742
  have _h741 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h742
    exact (inferInstance))
  have _h743 : Nonempty unitInterval := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact335 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact61 Shared01.fact174 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact333 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact337 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact74 Shared01.fact169 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact339 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic27 _ _ _ fact337 fact338 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact340 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact185 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact341 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact187 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact342 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact189 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact343 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact180 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact344 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact164 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact345 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic98 _ _ _ Shared01.fact178 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact346 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact54 Shared01.fact167 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact347 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact334 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact348 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic7 _ _ fact333 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact349 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic229 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact350 : RegularSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact69 Shared01.fact151 («conditional_rule.sum-regular» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact351 : WeaklyLocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact77 Shared01.fact153 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact352 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic1 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ ⊕ unitInterval)))
private theorem fact353 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact72 Shared01.fact175 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic229 _ _ _ Shared01.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact355 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic235 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact356 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have h789 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h789
  have _h788 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h789
    exact (inferInstance))
  have _h790 : Nonempty unitInterval := inferInstance
  propLogic138 _ _ _ _ _ Shared01.fact67 Shared01.fact185 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact357 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact356 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact358 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic236 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact46 Shared01.fact183 Shared01.fact35 Shared01.fact171 Shared01.fact160 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact359 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact357 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact360 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic231 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact361 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact362 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact49 Shared01.fact161 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact363 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact51 Shared01.fact163 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact364 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact52 Shared01.fact166 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact365 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact50 Shared01.fact162 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact366 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact76 Shared01.fact188 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact367 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact38 Shared01.fact154 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact368 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic228 _ _ _ Shared01.fact46 Shared01.fact183 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact369 : ¬(PreconnectedSpace (sp4)) :=
  have _h815 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h817 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h817
  have _h816 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h817
    exact (inferInstance))
  propLogic50 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact370 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h820 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h822 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h822
  have _h821 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h822
    exact (inferInstance))
  propLogic50 _ _ _ Shared02.fact13 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact371 : LocallyConnectedSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact167 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact372 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic108 _ _ _ Shared03.fact157 Shared02.fact11 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact373 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact372 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact374 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h831 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h833 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h833
  have _h832 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h833
    exact (inferInstance))
  propLogic49 _ _ _ Shared03.fact173 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact375 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h836 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h838 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h838
  have _h837 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h838
    exact (inferInstance))
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact376 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h841 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h843 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h843
  have _h842 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h843
    exact (inferInstance))
  propLogic49 _ _ _ Shared03.fact174 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h846 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h848 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h848
  have _h847 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h848
    exact (inferInstance))
  propLogic49 _ _ _ Shared03.fact165 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact378 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h851 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h853 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h853
  have _h852 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h853
    exact (inferInstance))
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact379 : ¬(DiscreteTopology (sp4)) :=
  have h857 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h857
  have _h856 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h857
    exact (inferInstance))
  propLogic93 _ _ Shared03.fact166 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact380 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h860 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h862 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h862
  have _h861 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h862
    exact (inferInstance))
  propLogic58 _ _ _ Shared03.fact169 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact381 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  have _h865 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h867 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h867
  have _h866 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h867
    exact (inferInstance))
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact161 Shared02.fact15 Shared02.fact30 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact382 : ¬(ContractibleSpace (sp4)) :=
  propLogic50 _ _ _ Shared02.fact14 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact383 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic114 _ _ _ Shared02.fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact384 : CompactSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact141 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact385 : LocallyCompactSpace (sp4) :=
  propLogic38 _ _ _ fact270 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact386 : SigmaCompactSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact159 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic55 _ _ _ fact275 Shared02.fact29 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact388 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic49 _ _ _ fact154 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact389 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h884 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h886 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h886
  have _h885 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h886
    exact (inferInstance))
  propLogic164 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact147 fact278 Shared02.fact30 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact390 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact389 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact391 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h891 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h893 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h893
  have _h892 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h893
    exact (inferInstance))
  propLogic158 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact147 Shared03.fact149 fact278 Shared02.fact30 Shared02.fact35 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact392 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact390 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact393 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h898 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h900 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h900
  have _h899 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h900
    exact (inferInstance))
  propLogic114 _ _ _ Shared02.fact33 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact394 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h903 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h905 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h905
  have _h904 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h905
    exact (inferInstance))
  propLogic111 _ _ _ _ _ Shared03.fact141 Shared03.fact151 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h908 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h910 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h910
  have _h909 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h910
    exact (inferInstance))
  propLogic58 _ _ _ Shared03.fact150 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact396 : RegularSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact160 Shared02.fact32 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact397 : T1Space (sp4) :=
  propLogic38 _ _ _ Shared03.fact154 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact398 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic3 _ _ _ _ _ fact386 fact396 fact397 fact381 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact399 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp4)))
private theorem fact400 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact164 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact401 : SecondCountableTopology (sp4) :=
  propLogic38 _ _ _ Shared03.fact149 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact402 : CompletelyNormalSpace (sp4) :=
  have h927 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h927
  have _h926 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h927
    exact (inferInstance))
  propLogic60 _ _ _ Shared02.fact3 Shared03.fact145 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact403 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact401 fact402 fact400 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact404 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact142 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact405 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic38 _ _ _ Shared03.fact155 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact406 : ¬(PreconnectedSpace (sp5)) :=
  have _h935 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h937 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h937
  have _h936 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h937
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact407 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h940 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h942 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h942
  have _h941 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h942
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact408 : LocallyConnectedSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact167 Shared02.fact28 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact409 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact406 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact410 : T1Space (sp5) :=
  propLogic52 _ _ _ Shared03.fact154 Shared02.fact39 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact411 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact173 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact412 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic27 _ _ _ fact410 fact411 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact413 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact414 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact165 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact416 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact417 : ¬(DiscreteTopology (sp5)) :=
  propLogic49 _ _ _ Shared03.fact166 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact418 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic49 _ _ _ Shared03.fact169 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact419 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic52 _ _ _ Shared03.fact161 Shared02.fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact420 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact407 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact421 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact422 : CompactSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact141 Shared02.fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact423 : RegularSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact160 Shared02.fact32 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact424 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact171 Shared02.fact44 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact425 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact423 fact424 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact426 : SigmaCompactSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact159 Shared02.fact36 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact427 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared02.fact29 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact428 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic90 _ _ _ Shared02.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact429 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h987 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h989 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h989
  have _h988 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h989
    exact (inferInstance))
  propLogic56 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact147 Shared02.fact30 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact430 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact429 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact431 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h994 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h996 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h996
  have _h995 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h996
    exact (inferInstance))
  propLogic57 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact155 Shared02.fact35 Shared03.fact147 Shared02.fact30 Shared03.fact158 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact432 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact430 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact433 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic114 _ _ _ Shared02.fact33 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact434 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic112 _ _ _ _ _ Shared03.fact141 Shared02.fact7 Shared03.fact151 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact435 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic49 _ _ _ Shared03.fact150 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact436 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact162 Shared02.fact19 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact437 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact163 Shared02.fact20 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact438 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact164 Shared02.fact18 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact439 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact175 Shared02.fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact440 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact142 Shared02.fact4 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact441 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact155 Shared02.fact35 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact442 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic178 _ _ _ _ Shared00.fact111 Shared00.fact122 Shared00.fact136 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact443 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ Shared00.fact136 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact444 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ Shared00.fact148 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact445 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ Shared00.fact145 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact446 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic15 _ _ _ _ Shared00.fact120 fact445 Shared00.fact127 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact447 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ Shared00.fact128 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact448 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact447 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h1033 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h1032 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared00.fact124 Shared00.fact137 h1033
  exact h1032
private theorem fact450 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic177 _ _ _ fact203 fact214 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact451 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact219 fact221 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact452 : BaireSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact199 fact219 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact453 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  propLogic16 _ _ _ _ _ fact203 fact452 fact224 fact188 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact454 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic15 _ _ _ _ fact229 fact204 fact191 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact455 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ fact233 fact191 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact456 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact455 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact457 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ fact228 fact191 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact458 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact459 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic38 _ _ _ Shared03.fact148 Shared03.fact168 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact460 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic21 _ _ _ fact459 Shared03.fact166 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact461 : T0Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared03.fact154 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidDendrite)))
private theorem fact462 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ _ Shared03.fact141 Shared03.fact148 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact463 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic237 _ _ _ _ _ fact461 fact462 Shared03.fact167 Shared03.fact170 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.RigidDendrite)))
private theorem fact464 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic14 _ _ fact278 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact465 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ _ Shared03.fact146 Shared03.fact157 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact0, fact1, fact8, fact9, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact10, fact19, fact20, fact22, fact30, fact33, fact34, fact36, fact38, fact39, fact48, fact49, fact50, fact53, fact52, fact54, fact57, fact60, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact0) (dec_false fact1) (dec_false fact8) (dec_false fact9) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact10) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_true fact30) (dec_true fact33) (dec_false fact34) (dec_true fact36) (dec_false fact38) (dec_false fact39) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact53) (dec_false fact52) (dec_false fact54) (dec_true fact57) (dec_true fact60) (dec_true fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact70, fact73⟩, realises32⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact81, fact82, fact83, fact85, fact87, fact84, fact88, fact89, fact90, fact91, fact79, fact92, fact86, fact93, fact94, fact95, fact98, fact99, fact100, fact78, fact101, fact102, fact103, fact104, fact106, fact107, fact108, fact109, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact84) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact79) (dec_false fact92) (dec_false fact86) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_true fact78) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_true fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact113, fact114⟩, realises45⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact115, fact116, fact118, fact119, fact123, fact122, fact124, fact125, fact126, fact128, fact130, fact131, fact134, fact135, fact136, fact138, fact143, fact145, fact151, fact155, fact157, fact158, fact160, fact161, fact165, fact166, fact167, fact169, fact171, fact173, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact115) (dec_false fact116) (dec_false fact118) (dec_false fact119) (dec_false fact123) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_true fact138) (dec_true fact143) (dec_true fact145) (dec_false fact151) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact169) (dec_true fact171) (dec_true fact173) (dec_true fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact178, fact179⟩, realises62⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact180, fact181, fact183, fact184, fact187, fact193, fact195, fact197, fact207, fact211, fact213, fact215, fact186, fact216, fact217, fact218, fact223, fact225, fact226, fact227, fact230, fact231, fact235, fact236, fact237, fact239, fact240, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact180) (dec_false fact181) (dec_true fact183) (dec_false fact184) (dec_false fact187) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact207) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact186) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact223) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact230) (dec_false fact231) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact239) (dec_false fact240) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact252, fact253⟩, realises129⟩
-- 0010000000001000110000000001111: product(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact271, fact272, fact276, fact277, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact288, fact289, fact290, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.RigidDendrite) × (ℕ)) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact271) (dec_true fact272) (dec_false fact276) (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (ℕ)), inferInstance, ⟨fact294, fact295⟩, realises133⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact296, fact297, fact298, fact299, fact302, fact301, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact326, fact325, fact327, fact328, fact329, fact330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact302) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact326) (dec_false fact325) (dec_true fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact331, fact332⟩, realises137⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact333, fact334, fact335, fact336, fact339, fact338, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact339) (dec_false fact338) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_true fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact367, fact368⟩, realises138⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact398, fact399, fact400, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_true fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact404, fact405⟩, realises142⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact406, fact407, fact408, fact409, fact412, fact411, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_false fact412) (dec_false fact411) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_true fact425) (dec_true fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_true fact438) (dec_true fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact440, fact441⟩, realises145⟩
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared00.fact120, Shared00.fact119, Shared00.fact140, fact442, fact443, Shared00.fact142, Shared00.fact146, Shared00.fact147, Shared00.fact149, Shared00.fact144, Shared00.fact135, Shared00.fact143, Shared00.fact136, Shared00.fact118, Shared00.fact126, Shared00.fact114, fact444, Shared00.fact113, Shared00.fact141, fact446, Shared00.fact128, fact447, Shared00.fact129, fact448, Shared00.fact125, fact449, Shared00.fact137, Shared00.fact134, Shared00.fact133, Shared00.fact131, Shared00.fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared00.fact120) (dec_true Shared00.fact119) (dec_true Shared00.fact140) (dec_false fact442) (dec_false fact443) (dec_false Shared00.fact142) (dec_false Shared00.fact146) (dec_false Shared00.fact147) (dec_false Shared00.fact149) (dec_false Shared00.fact144) (dec_false Shared00.fact135) (dec_false Shared00.fact143) (dec_false Shared00.fact136) (dec_true Shared00.fact118) (dec_false Shared00.fact126) (dec_false Shared00.fact114) (dec_false fact444) (dec_false Shared00.fact113) (dec_false Shared00.fact141) (dec_false fact446) (dec_false Shared00.fact128) (dec_false fact447) (dec_false Shared00.fact129) (dec_false fact448) (dec_true Shared00.fact125) (dec_false fact449) (dec_false Shared00.fact137) (dec_false Shared00.fact134) (dec_false Shared00.fact133) (dec_false Shared00.fact131) (dec_false Shared00.fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared00.fact111, Shared00.fact122⟩, realises172⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact229, fact189, fact182, fact450, fact190, fact192, fact194, fact196, fact206, fact210, fact212, fact214, fact185, fact188, fact228, fact198, fact451, fact224, fact453, fact454, fact455, fact456, fact234, fact457, fact233, fact238, fact205, fact246, fact245, fact244, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact229) (dec_true fact189) (dec_true fact182) (dec_false fact450) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact206) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact185) (dec_true fact188) (dec_true fact228) (dec_true fact198) (dec_true fact451) (dec_true fact224) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact234) (dec_false fact457) (dec_true fact233) (dec_false fact238) (dec_false fact205) (dec_false fact246) (dec_false fact245) (dec_false fact244) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact251, fact232⟩, realises179⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared03.fact147, fact458, Shared03.fact167, fact460, fact463, Shared03.fact173, Shared03.fact172, Shared03.fact174, Shared03.fact165, Shared03.fact170, Shared03.fact166, Shared03.fact169, Shared03.fact161, fact274, Shared03.fact146, Shared03.fact141, fact270, Shared03.fact159, fact275, fact154, fact278, fact464, Shared03.fact158, fact465, Shared03.fact153, Shared03.fact151, Shared03.fact150, Shared03.fact162, Shared03.fact163, Shared03.fact164, Shared03.fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared03.fact147) (dec_true fact458) (dec_true Shared03.fact167) (dec_false fact460) (dec_false fact463) (dec_false Shared03.fact173) (dec_false Shared03.fact172) (dec_false Shared03.fact174) (dec_false Shared03.fact165) (dec_false Shared03.fact170) (dec_false Shared03.fact166) (dec_false Shared03.fact169) (dec_true Shared03.fact161) (dec_true fact274) (dec_true Shared03.fact146) (dec_true Shared03.fact141) (dec_true fact270) (dec_true Shared03.fact159) (dec_false fact275) (dec_false fact154) (dec_false fact278) (dec_false fact464) (dec_false Shared03.fact158) (dec_false fact465) (dec_true Shared03.fact153) (dec_false Shared03.fact151) (dec_false Shared03.fact150) (dec_true Shared03.fact162) (dec_true Shared03.fact163) (dec_true Shared03.fact164) (dec_true Shared03.fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared03.fact142, Shared03.fact155⟩, realises188⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
