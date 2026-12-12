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
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SuslinCantorCone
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp1 := (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp2 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp3 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)
private noncomputable abbrev sp4 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp6 := (ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp7 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp8 := (TopologyByExample.CombSpace) ⊕ (Bool)
private noncomputable abbrev sp9 := (TopologyByExample.CombSpace) ⊕ (ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → ℕ) := by
  have h2 : Nonempty (ℕ → ℕ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.CompactCubes := by
  have h4 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp6)) :=
  have _h3 : Nonempty (ℕ → ℕ) := condition0
  have _h5 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h8 : Nonempty (ℕ → ℕ) := condition0
  have _h9 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic4 _ _ Shared00.fact462 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact6 : ¬(ContractibleSpace (sp6)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact7 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact8 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic45 _ _ _ Shared01.fact78 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact9 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h22 : Nonempty (ℕ → ℕ) := condition0
  have _h23 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic192 _ _ _ _ _ Shared03.fact76 Shared01.fact83 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact11 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact12 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic53 _ _ _ Shared03.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h32 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h31 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) Shared00.fact475 Shared00.fact459 h32
  exact h31
private theorem fact14 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ Shared01.fact55 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact15 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic4 _ _ Shared01.fact66 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem fact16 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact17 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact18 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition19 : Nonempty (ℕ → Bool) := by
  have h43 : Nonempty (ℕ → Bool) := inferInstance
  exact h43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition20 : Nonempty TopologyByExample.CombSpace := by
  have h45 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition21 : Nonempty (sp5) := by
  have h44 : Nonempty (ℕ → Bool) := condition19
  let : Nonempty (ℕ → Bool) := h44
  have h46 : Nonempty TopologyByExample.CombSpace := condition20
  let : Nonempty TopologyByExample.CombSpace := h46
  have h42 : Nonempty (sp5) := inferInstance
  exact h42
private theorem fact22 : ¬(PreconnectedSpace (sp2)) :=
  have _h47 : Nonempty (sp5) := condition21
  have _h48 : Nonempty (ℕ → ℕ) := condition0
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h51 : Nonempty (sp5) := condition21
  have _h52 : Nonempty (ℕ → ℕ) := condition0
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact24 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact25 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact26 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic93 _ _ _ Shared00.fact220 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact27 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact28 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h64 : Nonempty (ℕ → Bool) := condition19
  have _h65 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic45 _ _ _ Shared03.fact136 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact29 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic93 _ _ _ fact28 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact30 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h70 : Nonempty (ℕ → Bool) := condition19
  have _h71 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic45 _ _ _ Shared03.fact131 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact31 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic93 _ _ _ fact30 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact32 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h76 : Nonempty (ℕ → Bool) := condition19
  have _h77 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic45 _ _ _ Shared03.fact137 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact33 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic93 _ _ _ fact32 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact34 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h82 : Nonempty (ℕ → Bool) := condition19
  have _h83 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic45 _ _ _ Shared03.fact138 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact35 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic93 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact36 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact86 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact37 : ¬(DiscreteTopology (sp2)) :=
  propLogic91 _ _ _ Shared03.fact64 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact38 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h92 : Nonempty (ℕ → Bool) := condition19
  have _h93 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic54 _ _ _ Shared03.fact132 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact39 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic93 _ _ _ fact38 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact40 : ¬(ContractibleSpace (sp2)) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact41 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact42 : ¬(CompactSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact43 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact81 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact44 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact90 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact431 Shared03.fact129 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact46 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic93 _ _ _ fact45 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact47 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic107 _ _ _ Shared00.fact221 Shared03.fact79 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h113 : Nonempty (sp5) := condition21
  have _h114 : Nonempty (ℕ → ℕ) := condition0
  propLogic193 _ _ _ _ _ fact30 Shared03.fact76 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact50 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h120 : Nonempty (ℕ → Bool) := condition19
  have _h121 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact441 Shared03.fact366 Shared03.fact103 Shared03.fact106 Shared03.fact107 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact51 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic195 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 Shared03.fact89 Shared00.fact223 Shared03.fact78 fact50 («conditional_rule.sum-lc-nlc-symmetry» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic109 _ _ _ Shared03.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact54 : SecondCountableTopology (sp2) :=
  propLogic92 _ _ _ Shared00.fact228 Shared03.fact61 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact55 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h133 : Nonempty (ℕ → Bool) := condition19
  have _h134 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic54 _ _ _ Shared03.fact121 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic93 _ _ _ fact55 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h137 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h128 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact54 fact56 h137
  exact h128
private theorem fact58 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic92 _ _ _ Shared00.fact211 Shared03.fact63 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact59 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic92 _ _ _ Shared00.fact212 Shared03.fact69 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact60 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic92 _ _ _ Shared00.fact210 Shared03.fact58 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact61 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic92 _ _ _ Shared00.fact232 Shared03.fact93 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact62 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic92 _ _ _ Shared00.fact198 Shared03.fact43 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact63 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic92 _ _ _ Shared00.fact230 Shared03.fact89 («conditional_rule.sum-separable» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact64 : ¬(PreconnectedSpace (sp7)) :=
  have _h151 : Nonempty TopologyByExample.CombSpace := condition20
  have _h152 : Nonempty (ℕ → ℕ) := condition0
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact65 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h155 : Nonempty TopologyByExample.CombSpace := condition20
  have _h156 : Nonempty (ℕ → ℕ) := condition0
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact66 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact67 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact68 : T1Space (sp7) :=
  propLogic92 _ _ _ Shared03.fact112 Shared03.fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact69 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact70 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact71 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact131 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact72 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact137 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact74 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact86 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact75 : ¬(DiscreteTopology (sp7)) :=
  propLogic91 _ _ _ Shared03.fact64 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact76 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact132 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact77 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic92 _ _ _ Shared03.fact113 Shared03.fact77 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact78 : ¬(ContractibleSpace (sp7)) :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact79 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact80 : ¬(CompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact81 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact81 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact82 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact90 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact83 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact129 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact84 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic107 _ _ _ Shared03.fact123 Shared03.fact79 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact85 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h197 : Nonempty TopologyByExample.CombSpace := condition20
  have _h198 : Nonempty (ℕ → ℕ) := condition0
  propLogic193 _ _ _ _ _ Shared03.fact131 Shared03.fact76 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact86 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic195 _ _ _ _ _ _ _ _ _ _ Shared03.fact135 Shared03.fact89 Shared03.fact127 Shared03.fact78 Shared03.fact109 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact89 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic109 _ _ _ Shared03.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact90 : SecondCountableTopology (sp7) :=
  propLogic92 _ _ _ Shared03.fact106 Shared03.fact61 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact91 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic93 _ _ _ Shared03.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h213 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h208 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact90 fact91 h213
  exact h208
private theorem fact93 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic92 _ _ _ Shared03.fact114 Shared03.fact63 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact94 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic92 _ _ _ Shared03.fact115 Shared03.fact69 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact95 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic92 _ _ _ Shared03.fact116 Shared03.fact58 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact96 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic26 _ _ _ Shared03.fact128 Shared03.fact115 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
private theorem fact97 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic92 _ _ _ fact96 Shared03.fact93 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact98 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic92 _ _ _ Shared03.fact101 Shared03.fact43 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact99 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic92 _ _ _ Shared03.fact135 Shared03.fact89 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact100 : ¬(PreconnectedSpace (sp5)) :=
  have _h229 : Nonempty (ℕ → Bool) := condition19
  have _h230 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic43 _ _ _ Shared00.fact12 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h233 : Nonempty (ℕ → Bool) := condition19
  have _h234 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic43 _ _ _ Shared00.fact14 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h237 : Nonempty (ℕ → Bool) := condition19
  have _h238 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic43 _ _ _ Shared03.fact364 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic58 _ _ _ Shared00.fact59 Shared03.fact122 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact105 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h245 : Nonempty (ℕ → Bool) := condition19
  have _h246 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic43 _ _ _ Shared03.fact414 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(DiscreteTopology (sp5)) :=
  have _h249 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic49 _ _ Shared03.fact390 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact107 : ¬(ContractibleSpace (sp5)) :=
  propLogic43 _ _ _ Shared00.fact15 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic53 _ _ _ Shared00.fact25 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : CompactSpace (sp5) :=
  propLogic38 _ _ _ Shared03.fact354 Shared03.fact95 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h258 : Nonempty (ℕ → Bool) := condition19
  have _h259 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic196 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact441 Shared03.fact103 Shared03.fact107 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact113 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h266 : Nonempty (ℕ → Bool) := condition19
  have _h267 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic53 _ _ _ Shared00.fact54 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h270 : Nonempty (ℕ → Bool) := condition19
  have _h271 : Nonempty TopologyByExample.CombSpace := condition20
  propLogic197 _ _ _ _ _ Shared03.fact95 Shared03.fact126 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem fact116 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact117 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact119 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact118 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact120 : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact121 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact122 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic28 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact124 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact121 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact125 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact126 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact127 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic41 _ _ _ fact115 fact126 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact128 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic89 _ _ _ fact119 fact127 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact129 : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact130 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact121 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact131 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem fact132 : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact133 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact134 : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem fact135 : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact136 : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact137 : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic33 _ _ _ fact135 fact136 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact138 : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact139 : BaireSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact140 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic34 _ _ _ _ _ fact120 fact139 fact138 fact133 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact141 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact142 : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact143 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic32 _ _ _ _ fact115 fact141 fact142 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact144 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem fact145 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact146 : CountablyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact147 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact148 : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic6 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact149 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic35 _ _ _ fact115 fact144 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact150 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic88 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact152 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h330 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h329 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogic89 (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) fact115 fact117 h330
  exact h329
private theorem fact154 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact155 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic30 _ _ _ _ _ fact138 fact135 fact141 fact131 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact156 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic8 _ _ fact155 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact157 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic31 _ _ _ _ fact156 fact148 fact135 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact158 : NormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic6 _ _ _ fact134 fact120 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact159 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic26 _ _ _ fact158 fact156 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact160 : LindelofSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact161 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic26 _ _ _ fact119 fact160 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace) :=
  propLogic89 _ _ _ Shared03.fact94 Shared03.fact122 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CombSpace)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ Shared03.fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
private theorem fact165 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty (sp2) := by
  have h355 : Nonempty (sp5) := condition21
  let : Nonempty (sp5) := h355
  have h354 : Nonempty (sp2) := inferInstance
  exact h354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty Bool := by
  have h358 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h358
  have h357 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h358
    exact (inferInstance))
  exact h357
private theorem fact168 : ¬(PreconnectedSpace (sp1)) :=
  have _h356 : Nonempty (sp2) := condition166
  have _h359 : Nonempty Bool := condition167
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h362 : Nonempty (sp2) := condition166
  have _h363 : Nonempty Bool := condition167
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact170 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic93 _ _ _ fact24 («conditional_rule.sum-locally-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact171 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact172 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic93 _ _ _ fact26 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp2)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact174 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic93 _ _ _ fact29 («conditional_rule.sum-totally-path-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact175 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic93 _ _ _ fact31 («conditional_rule.sum-totally-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact176 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic93 _ _ _ fact33 («conditional_rule.sum-totally-separated» (X := (sp2)) (Y := (Bool)))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic93 _ _ _ fact35 («conditional_rule.sum-zero-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic93 _ _ _ fact36 («conditional_rule.sum-scattered» (X := (sp2)) (Y := (Bool)))
private theorem fact179 : ¬(DiscreteTopology (sp1)) :=
  propLogic93 _ _ _ fact37 («conditional_rule.sum-discrete» (X := (sp2)) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic93 _ _ _ fact39 («conditional_rule.sum-punctiform» (X := (sp2)) (Y := (Bool)))
private theorem fact181 : ¬(ContractibleSpace (sp1)) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact182 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact183 : ¬(CompactSpace (sp1)) :=
  propLogic93 _ _ _ fact42 («conditional_rule.sum-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact184 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic93 _ _ _ fact43 («conditional_rule.sum-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact185 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic93 _ _ _ fact44 («conditional_rule.sum-sigma-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic91 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact187 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic94 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h402 : Nonempty (sp2) := condition166
  have _h403 : Nonempty Bool := condition167
  propLogic150 _ _ _ fact24 Shared03.fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp2)) (Y := (Bool)))
private theorem fact189 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact190 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ fact63 Shared03.fact175 fact47 Shared03.fact144 fact51 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp2)) (Y := (Bool)))
private theorem fact191 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact189 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact192 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic109 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact193 : SecondCountableTopology (sp1) :=
  propLogic92 _ _ _ fact54 Shared03.fact174 («conditional_rule.sum-second-countable» (X := (sp2)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic93 _ _ _ fact56 («conditional_rule.sum-embeddable-in-real-line» (X := (sp2)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h418 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h413 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact193 fact194 h418
  exact h413
private theorem fact196 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic92 _ _ _ fact58 Shared03.fact155 («conditional_rule.sum-dim-at-most-one» (X := (sp2)) (Y := (Bool)))
private theorem fact197 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic92 _ _ _ fact59 Shared03.fact156 («conditional_rule.sum-finite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact198 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic92 _ _ _ fact60 Shared03.fact154 («conditional_rule.sum-countable-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic92 _ _ _ fact61 Shared03.fact182 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic92 _ _ _ fact62 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := (sp2)) (Y := (Bool)))
private theorem fact201 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic92 _ _ _ fact63 Shared03.fact175 («conditional_rule.sum-separable» (X := (sp2)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty TopologyByExample.MetricFan := by
  have h433 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h433
private theorem fact203 : ¬(PreconnectedSpace (sp0)) :=
  have _h432 : Nonempty (sp5) := condition21
  have _h434 : Nonempty TopologyByExample.MetricFan := condition202
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact204 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h437 : Nonempty (sp5) := condition21
  have _h438 : Nonempty TopologyByExample.MetricFan := condition202
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact205 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact197 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact206 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact207 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic93 _ _ _ Shared00.fact220 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact208 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact209 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic93 _ _ _ fact28 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact210 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic93 _ _ _ fact30 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact211 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic93 _ _ _ fact32 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic93 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact213 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic93 _ _ _ fact105 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact214 : ¬(DiscreteTopology (sp0)) :=
  propLogic91 _ _ _ Shared02.fact185 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact215 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic93 _ _ _ fact38 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact216 : ¬(ContractibleSpace (sp0)) :=
  propLogic5 _ _ fact204 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact217 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact218 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact172 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact219 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact166 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact220 : SigmaCompactSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact231 Shared02.fact205 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact221 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact222 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic94 _ _ _ Shared02.fact194 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact223 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h477 : Nonempty (sp5) := condition21
  have _h478 : Nonempty TopologyByExample.MetricFan := condition202
  propLogic193 _ _ _ _ _ fact30 Shared02.fact200 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact224 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact223 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact225 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic173 _ _ _ _ _ _ _ Shared00.fact228 Shared02.fact187 Shared02.fact173 Shared02.fact185 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact227 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic109 _ _ _ Shared02.fact203 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact228 : SecondCountableTopology (sp0) :=
  propLogic92 _ _ _ Shared00.fact228 Shared02.fact187 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact229 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic93 _ _ _ fact55 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h493 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h488 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact228 fact229 h493
  exact h488
private theorem fact231 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact211 Shared02.fact184 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact232 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact212 Shared02.fact191 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact233 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact210 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact234 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact232 Shared02.fact210 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact198 Shared02.fact175 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact236 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic92 _ _ _ Shared00.fact230 Shared02.fact204 («conditional_rule.sum-separable» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nonempty ℕ := by
  have h509 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h509
  have h508 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h509
    exact (inferInstance))
  exact h508
private theorem fact238 : ¬(PreconnectedSpace (sp4)) :=
  have _h507 : Nonempty (sp5) := condition21
  have _h510 : Nonempty ℕ := condition237
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (ℕ)))
private theorem fact239 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h513 : Nonempty (sp5) := condition21
  have _h514 : Nonempty ℕ := condition237
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (ℕ)))
private theorem fact240 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic93 _ _ _ fact102 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (ℕ)))
private theorem fact241 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact242 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic93 _ _ _ Shared00.fact220 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (ℕ)))
private theorem fact243 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic93 _ _ _ fact28 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (ℕ)))
private theorem fact245 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic93 _ _ _ fact30 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (ℕ)))
private theorem fact246 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic93 _ _ _ fact32 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (ℕ)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic93 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact248 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic93 _ _ _ fact105 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (ℕ)))
private theorem fact249 : ¬(DiscreteTopology (sp4)) :=
  propLogic93 _ _ _ fact106 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (ℕ)))
private theorem fact250 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic93 _ _ _ fact38 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (ℕ)))
private theorem fact251 : ¬(ContractibleSpace (sp4)) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact252 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact253 : ¬(CompactSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact254 : LocallyCompactSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact223 Shared02.fact422 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact255 : SigmaCompactSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact231 Shared02.fact437 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact256 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic91 _ _ _ Shared01.fact341 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact257 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic94 _ _ _ Shared02.fact396 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (ℕ)))
private theorem fact258 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h553 : Nonempty (sp5) := condition21
  have _h554 : Nonempty ℕ := condition237
  propLogic150 _ _ _ fact102 Shared02.fact421 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (ℕ)))
private theorem fact259 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ fact258 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact260 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 Shared03.fact88 Shared00.fact221 Shared03.fact37 fact50 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp5)) (Y := (ℕ)))
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact262 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic109 _ _ _ Shared00.fact110 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (ℕ)))
private theorem fact263 : SecondCountableTopology (sp4) :=
  propLogic92 _ _ _ Shared00.fact228 Shared03.fact60 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (ℕ)))
private theorem fact264 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic93 _ _ _ fact55 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h569 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h564 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact263 fact264 h569
  exact h564
private theorem fact266 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact211 Shared02.fact381 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (ℕ)))
private theorem fact267 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact212 Shared02.fact388 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact268 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact210 Shared02.fact377 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact269 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact232 Shared02.fact451 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact198 Shared03.fact42 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (ℕ)))
private theorem fact271 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic92 _ _ _ Shared00.fact230 Shared03.fact88 («conditional_rule.sum-separable» (X := (sp5)) (Y := (ℕ)))
private theorem fact272 : ¬(PreconnectedSpace (sp9)) :=
  have _h583 : Nonempty TopologyByExample.CombSpace := condition20
  have _h584 : Nonempty ℕ := condition237
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact273 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h587 : Nonempty TopologyByExample.CombSpace := condition20
  have _h588 : Nonempty ℕ := condition237
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact274 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact119 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact275 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact276 : T1Space (sp9) :=
  propLogic92 _ _ _ Shared03.fact112 Shared03.fact66 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact277 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ _ fact276 fact277 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact279 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact131 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact137 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact134 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact283 : ¬(DiscreteTopology (sp9)) :=
  propLogic93 _ _ _ Shared03.fact120 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact284 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact132 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact285 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic92 _ _ _ Shared03.fact113 Shared02.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact286 : ¬(ContractibleSpace (sp9)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact287 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact288 : ¬(CompactSpace (sp9)) :=
  propLogic91 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact289 : LocallyCompactSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact127 Shared02.fact422 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact290 : SigmaCompactSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact110 Shared02.fact437 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact291 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact129 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact292 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic94 _ _ _ Shared02.fact396 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact293 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h629 : Nonempty TopologyByExample.CombSpace := condition20
  have _h630 : Nonempty ℕ := condition237
  propLogic150 _ _ _ Shared03.fact119 Shared02.fact421 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact294 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic5 _ _ fact293 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact295 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ Shared03.fact135 Shared03.fact88 Shared03.fact123 Shared03.fact37 Shared03.fact109 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact296 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact297 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic121 _ _ _ Shared03.fact133 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact298 : SecondCountableTopology (sp9) :=
  propLogic92 _ _ _ Shared03.fact106 Shared03.fact60 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic93 _ _ _ Shared03.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h645 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h640 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact298 fact299 h645
  exact h640
private theorem fact301 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact114 Shared02.fact381 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact302 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact115 Shared02.fact388 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact303 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact116 Shared02.fact377 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic92 _ _ _ fact96 Shared02.fact451 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact101 Shared03.fact42 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact306 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic92 _ _ _ Shared03.fact135 Shared03.fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact307 : ¬(PreconnectedSpace (sp3)) :=
  have _h659 : Nonempty (sp5) := condition21
  have _h660 : Nonempty Bool := condition167
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact308 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h663 : Nonempty (sp5) := condition21
  have _h664 : Nonempty Bool := condition167
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact309 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic93 _ _ _ fact102 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic5 _ _ fact307 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact311 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic93 _ _ _ Shared00.fact220 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact313 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic93 _ _ _ fact28 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact314 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic93 _ _ _ fact30 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact315 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic93 _ _ _ fact32 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (Bool)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic93 _ _ _ fact34 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic93 _ _ _ fact105 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Bool)))
private theorem fact318 : ¬(DiscreteTopology (sp3)) :=
  propLogic93 _ _ _ fact106 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (Bool)))
private theorem fact319 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic93 _ _ _ fact38 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (Bool)))
private theorem fact320 : ¬(ContractibleSpace (sp3)) :=
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact321 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic4 _ _ fact307 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact322 : CompactSpace (sp3) :=
  propLogic92 _ _ _ fact109 Shared03.fact143 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact323 : LocallyCompactSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact223 Shared03.fact165 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact324 : SigmaCompactSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact231 Shared03.fact176 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact326 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic94 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact327 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h703 : Nonempty (sp5) := condition21
  have _h704 : Nonempty Bool := condition167
  propLogic150 _ _ _ fact102 Shared03.fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ fact327 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact329 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 Shared03.fact175 Shared00.fact221 Shared03.fact144 fact50 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp5)) (Y := (Bool)))
private theorem fact330 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ fact328 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact331 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic109 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact332 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ fact109 Shared03.fact143 fact114 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic93 _ _ _ fact55 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (Bool)))
private theorem fact334 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact211 Shared03.fact155 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (Bool)))
private theorem fact335 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact212 Shared03.fact156 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact336 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact210 Shared03.fact154 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact337 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact232 Shared03.fact182 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact338 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact198 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (Bool)))
private theorem fact339 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic92 _ _ _ Shared00.fact230 Shared03.fact175 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Bool)))
private theorem fact340 : ¬(PreconnectedSpace (sp8)) :=
  have _h731 : Nonempty TopologyByExample.CombSpace := condition20
  have _h732 : Nonempty Bool := condition167
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h735 : Nonempty TopologyByExample.CombSpace := condition20
  have _h736 : Nonempty Bool := condition167
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact342 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact343 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact344 : T1Space (sp8) :=
  propLogic60 _ _ _ Shared03.fact112 Shared03.fact179 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact346 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic2 _ _ _ fact344 fact345 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact347 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact131 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact348 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact137 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact134 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact351 : ¬(DiscreteTopology (sp8)) :=
  propLogic43 _ _ _ Shared03.fact120 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact352 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact132 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact353 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic60 _ _ _ Shared03.fact113 Shared03.fact159 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact354 : ¬(ContractibleSpace (sp8)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic4 _ _ fact340 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact356 : CompactSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact95 Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact357 : LocallyCompactSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact127 Shared03.fact165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact358 : SigmaCompactSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact110 Shared03.fact176 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact129 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact360 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic66 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h777 : Nonempty TopologyByExample.CombSpace := condition20
  have _h778 : Nonempty Bool := condition167
  propLogic139 _ _ _ Shared03.fact119 Shared03.fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic5 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic65 _ _ _ _ _ _ _ _ _ _ Shared03.fact135 Shared03.fact175 Shared03.fact123 Shared03.fact144 Shared03.fact109 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic5 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic53 _ _ _ Shared03.fact133 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact366 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ Shared03.fact95 Shared03.fact143 Shared03.fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact367 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic43 _ _ _ Shared03.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact368 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact114 Shared03.fact155 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact369 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact115 Shared03.fact156 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact370 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact116 Shared03.fact154 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact371 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic60 _ _ _ fact96 Shared03.fact182 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact372 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact101 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact373 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic60 _ _ _ Shared03.fact135 Shared03.fact175 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact374 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
private theorem fact375 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact376 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
private theorem fact377 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact374 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact378 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact379 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
private theorem fact380 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact381 : ¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact382 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.metrizable_closure
private theorem fact383 : T2Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact384 : T1Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact385 : T0Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact386 : ¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic35 _ _ _ fact385 fact381 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact387 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic28 _ _ _ fact384 fact380 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact388 : ¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact389 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact390 : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.compact_closure
private theorem fact391 : CountablyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact392 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact393 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic6 _ _ _ fact391 fact392 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact394 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder := TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h836 : (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h829 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic38 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact393 fact394 h836
    exact h829
private theorem fact396 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact395 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact397 : ¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact375 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact398 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact399 : RegularSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact400 : WeaklyLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact401 : LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic33 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact402 : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact403 : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
private theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic24 _ _ fact403 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact405 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic22 _ _ _ fact403 fact388 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact406 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact405 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact407 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic199 _ _ _ _ fact390 fact395 fact380 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact408 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact406 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact409 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic90 _ _ _ fact395 fact389 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)) (h2 := h2))
private theorem fact410 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact411 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact410 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact412 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h870 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h869 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) fact394 h870
    exact h869
private theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic20 _ _ _ _ fact393 fact413 fact412 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact415 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic33 _ _ _ fact382 fact400 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact416 : TopologicalSpace.SeparableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic8 _ _ fact393 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact2, fact3, Shared00.fact469, fact4, fact5, Shared00.fact482, Shared00.fact481, Shared00.fact484, Shared00.fact495, Shared00.fact473, Shared00.fact457, Shared00.fact471, Shared00.fact462, fact6, fact7, Shared00.fact434, Shared00.fact467, Shared00.fact478, fact8, Shared00.fact465, fact9, fact10, Shared00.fact448, fact11, fact12, fact13, Shared00.fact459, Shared00.fact455, Shared00.fact460, Shared00.fact452, Shared00.fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact2) (dec_false fact3) (dec_false Shared00.fact469) (dec_false fact4) (dec_false fact5) (dec_false Shared00.fact482) (dec_false Shared00.fact481) (dec_false Shared00.fact484) (dec_false Shared00.fact495) (dec_false Shared00.fact473) (dec_false Shared00.fact457) (dec_false Shared00.fact471) (dec_false Shared00.fact462) (dec_false fact6) (dec_false fact7) (dec_false Shared00.fact434) (dec_false Shared00.fact467) (dec_false Shared00.fact478) (dec_false fact8) (dec_false Shared00.fact465) (dec_false fact9) (dec_false fact10) (dec_false Shared00.fact448) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false Shared00.fact459) (dec_false Shared00.fact455) (dec_false Shared00.fact460) (dec_true Shared00.fact452) (dec_true Shared00.fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨Shared00.fact437, Shared00.fact476⟩, realises57⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨Shared01.fact55, Shared01.fact56, Shared01.fact62, fact14, fact15, Shared01.fact82, Shared01.fact83, Shared01.fact86, Shared01.fact88, Shared01.fact84, Shared01.fact63, Shared01.fact79, Shared01.fact66, Shared01.fact57, Shared01.fact65, Shared01.fact51, Shared01.fact73, Shared01.fact75, Shared01.fact78, Shared01.fact67, fact16, fact17, Shared01.fact58, fact18, Shared01.fact80, Shared01.fact70, Shared01.fact64, Shared01.fact61, Shared01.fact60, Shared01.fact59, Shared01.fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false Shared01.fact55) (dec_false Shared01.fact56) (dec_false Shared01.fact62) (dec_false fact14) (dec_false fact15) (dec_false Shared01.fact82) (dec_false Shared01.fact83) (dec_false Shared01.fact86) (dec_false Shared01.fact88) (dec_false Shared01.fact84) (dec_false Shared01.fact63) (dec_false Shared01.fact79) (dec_false Shared01.fact66) (dec_false Shared01.fact57) (dec_false Shared01.fact65) (dec_true Shared01.fact51) (dec_true Shared01.fact73) (dec_true Shared01.fact75) (dec_false Shared01.fact78) (dec_false Shared01.fact67) (dec_false fact16) (dec_false fact17) (dec_false Shared01.fact58) (dec_false fact18) (dec_false Shared01.fact80) (dec_false Shared01.fact70) (dec_false Shared01.fact64) (dec_false Shared01.fact61) (dec_false Shared01.fact60) (dec_true Shared01.fact59) (dec_true Shared01.fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨Shared01.fact49, Shared01.fact85⟩, realises62⟩
-- 0000000000000000000000000001111: sum(product(cantor-set, comb-space), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) := ⟨fact22, fact23, fact24, fact25, fact27, fact29, fact31, fact33, fact35, fact36, fact37, fact39, fact26, fact40, fact41, fact42, fact43, fact44, fact46, fact47, fact48, fact49, fact51, fact52, fact53, fact57, fact56, fact58, fact59, fact60, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  Core.mk_realises 2013265920 (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact26) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact57) (dec_false fact56) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact62, fact63⟩, realises102⟩
-- 0000000000001000000000000001111: sum(comb-space, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) := ⟨fact64, fact65, fact66, fact67, fact70, fact69, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact92, fact91, fact93, fact94, fact95, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  Core.mk_realises 2013270016 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact70) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact92) (dec_false fact91) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_true fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact98, fact99⟩, realises104⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact100, fact101, fact102, fact103, fact104, fact28, fact30, fact32, fact34, fact105, fact106, fact38, Shared00.fact220, fact107, fact108, fact109, Shared00.fact223, Shared00.fact231, fact45, Shared00.fact221, fact110, fact111, fact50, fact112, fact113, fact114, fact55, Shared00.fact211, Shared00.fact212, Shared00.fact210, Shared00.fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact105) (dec_false fact106) (dec_false fact38) (dec_false Shared00.fact220) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true Shared00.fact223) (dec_true Shared00.fact231) (dec_false fact45) (dec_false Shared00.fact221) (dec_false fact110) (dec_false fact111) (dec_false fact50) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact55) (dec_true Shared00.fact211) (dec_true Shared00.fact212) (dec_true Shared00.fact210) (dec_true Shared00.fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨Shared00.fact198, Shared00.fact230⟩, realises115⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨fact115, fact116, fact117, fact122, fact123, fact121, fact124, fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact137, fact138, fact140, fact143, fact144, fact145, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact122) (dec_false fact123) (dec_false fact121) (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_true fact133) (dec_true fact134) (dec_true fact137) (dec_true fact138) (dec_false fact140) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_true fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact118, fact161⟩, realises122⟩
-- 1100000000001111110000000001111: comb-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (PreconnectedSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace) ∧ (¬(LocallyConnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CombSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace)) ∧ (¬(DiscreteTopology TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace) ∧ (ContractibleSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CombSpace) ∧ (CompactSpace TopologyByExample.CombSpace) ∧ (LocallyCompactSpace TopologyByExample.CombSpace) ∧ (SigmaCompactSpace TopologyByExample.CombSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace) := ⟨Shared03.fact103, Shared03.fact130, Shared03.fact119, fact162, fact163, Shared03.fact136, Shared03.fact131, Shared03.fact137, Shared03.fact138, Shared03.fact134, Shared03.fact120, Shared03.fact132, Shared03.fact113, Shared03.fact104, Shared03.fact102, Shared03.fact95, Shared03.fact127, Shared03.fact110, Shared03.fact129, Shared03.fact123, Shared03.fact107, fact164, Shared03.fact109, fact165, Shared03.fact133, Shared03.fact126, Shared03.fact121, Shared03.fact114, Shared03.fact115, Shared03.fact116, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.CombSpace) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared03.fact103) (dec_true Shared03.fact130) (dec_false Shared03.fact119) (dec_false fact162) (dec_false fact163) (dec_false Shared03.fact136) (dec_false Shared03.fact131) (dec_false Shared03.fact137) (dec_false Shared03.fact138) (dec_false Shared03.fact134) (dec_false Shared03.fact120) (dec_false Shared03.fact132) (dec_true Shared03.fact113) (dec_true Shared03.fact104) (dec_true Shared03.fact102) (dec_true Shared03.fact95) (dec_true Shared03.fact127) (dec_true Shared03.fact110) (dec_false Shared03.fact129) (dec_false Shared03.fact123) (dec_false Shared03.fact107) (dec_false fact164) (dec_false Shared03.fact109) (dec_false fact165) (dec_false Shared03.fact133) (dec_false Shared03.fact126) (dec_false Shared03.fact121) (dec_true Shared03.fact114) (dec_true Shared03.fact115) (dec_true Shared03.fact116) (dec_true fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CombSpace), inferInstance, ⟨Shared03.fact101, Shared03.fact135⟩, realises124⟩
-- 0000000000000000000100000001111: sum(sum(product(cantor-set, comb-space), baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact168, fact169, fact170, fact171, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact172, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact195, fact194, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  Core.mk_realises 2013790208 (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact172) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact195) (dec_false fact194) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact200, fact201⟩, realises126⟩
-- 0000000000000000010100000001111: sum(product(cantor-set, comb-space), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) := ⟨fact203, fact204, fact205, fact206, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact207, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact230, fact229, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  Core.mk_realises 2013921280 (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact207) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact230) (dec_false fact229) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact235, fact236⟩, realises131⟩
-- 0000000000000000110100000001111: sum(product(cantor-set, comb-space), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) := ⟨fact238, fact239, fact240, fact241, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact242, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact265, fact264, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  Core.mk_realises 2013986816 (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact242) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact265) (dec_false fact264) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), inferInstance, ⟨fact270, fact271⟩, realises134⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨fact272, fact273, fact274, fact275, fact278, fact277, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact300, fact299, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact278) (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact300) (dec_false fact299) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨fact305, fact306⟩, realises136⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact307, fact308, fact309, fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact311, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact311) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact338, fact339⟩, realises138⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact340, fact341, fact342, fact343, fact346, fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact346) (dec_false fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact372, fact373⟩, realises140⟩
-- 0000000000001001110100000111111: closure-fourteen-set-example
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := ⟨fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact386, fact387, fact388, fact389, fact396, fact397, fact398, fact390, fact401, fact402, fact404, fact403, fact405, fact406, fact407, fact408, fact409, fact394, fact395, fact410, fact411, fact412, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.ClosureComplementSubsets.ClosureSpace) = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  Core.mk_realises 2114686976 (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_true fact390) (dec_true fact401) (dec_true fact402) (dec_false fact404) (dec_true fact403) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact394) (dec_true fact395) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosureComplementSubsets.ClosureSpace), inferInstance, ⟨fact415, fact416⟩, realises172⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
