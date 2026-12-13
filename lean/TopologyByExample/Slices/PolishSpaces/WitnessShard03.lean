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
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h8 : Nonempty (ℕ → ℕ) := condition0
  have _h9 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ Shared01.fact502 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact6 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact7 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact8 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared02.fact90 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact9 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h22 : Nonempty (ℕ → ℕ) := condition0
  have _h23 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic190 _ _ _ _ _ Shared02.fact40 Shared02.fact96 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact11 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact12 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic96 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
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
  have h31 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) Shared01.fact516 Shared01.fact499 h32
  exact h31
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact16 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition17 : Nonempty (ℕ → Bool) := by
  have h39 : Nonempty (ℕ → Bool) := inferInstance
  exact h39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition18 : Nonempty TopologyByExample.CombSpace := by
  have h41 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition19 : Nonempty (sp5) := by
  have h40 : Nonempty (ℕ → Bool) := condition17
  let : Nonempty (ℕ → Bool) := h40
  have h42 : Nonempty TopologyByExample.CombSpace := condition18
  let : Nonempty TopologyByExample.CombSpace := h42
  have h38 : Nonempty (sp5) := inferInstance
  exact h38
private theorem fact20 : ¬(PreconnectedSpace (sp2)) :=
  have _h43 : Nonempty (sp5) := condition19
  have _h44 : Nonempty (ℕ → ℕ) := condition0
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact21 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h47 : Nonempty (sp5) := condition19
  have _h48 : Nonempty (ℕ → ℕ) := condition0
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact24 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic51 _ _ _ Shared01.fact242 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact25 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact26 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h60 : Nonempty (ℕ → Bool) := condition17
  have _h61 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic57 _ _ _ Shared03.fact44 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact27 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic51 _ _ _ fact26 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact28 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h66 : Nonempty (ℕ → Bool) := condition17
  have _h67 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic57 _ _ _ Shared03.fact39 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact29 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic51 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact30 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h72 : Nonempty (ℕ → Bool) := condition17
  have _h73 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic57 _ _ _ Shared03.fact45 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact31 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact32 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h78 : Nonempty (ℕ → Bool) := condition17
  have _h79 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic57 _ _ _ Shared03.fact46 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact33 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic51 _ _ _ fact32 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact34 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact53 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact35 : ¬(DiscreteTopology (sp2)) :=
  propLogic50 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact36 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h88 : Nonempty (ℕ → Bool) := condition17
  have _h89 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic97 _ _ _ Shared03.fact40 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact37 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic51 _ _ _ fact36 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact38 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact40 : ¬(CompactSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact41 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact42 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact57 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact43 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic64 _ _ _ Shared01.fact297 Shared03.fact37 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ fact43 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic54 _ _ _ Shared01.fact243 Shared02.fact46 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h109 : Nonempty (sp5) := condition19
  have _h110 : Nonempty (ℕ → ℕ) := condition0
  propLogic191 _ _ _ _ _ fact28 Shared02.fact40 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h116 : Nonempty (ℕ → Bool) := condition17
  have _h117 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact309 Shared03.fact329 Shared03.fact10 Shared03.fact14 Shared03.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ Shared01.fact263 Shared02.fact56 Shared01.fact248 Shared02.fact45 fact48 («conditional_rule.sum-lc-nlc-symmetry» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact51 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic56 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact52 : SecondCountableTopology (sp2) :=
  propLogic48 _ _ _ Shared01.fact259 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h129 : Nonempty (ℕ → Bool) := condition17
  have _h130 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic97 _ _ _ Shared03.fact28 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact54 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic51 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h133 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h124 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact52 fact54 h133
  exact h124
private theorem fact56 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic48 _ _ _ Shared01.fact221 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact57 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared01.fact222 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact58 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared01.fact215 Shared02.fact22 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact59 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared01.fact266 Shared02.fact62 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact60 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic48 _ _ _ Shared01.fact201 Shared02.fact8 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact61 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic48 _ _ _ Shared01.fact263 Shared02.fact56 («conditional_rule.sum-separable» (X := (sp5)) (Y := (ℕ → ℕ)))
private theorem fact62 : ¬(PreconnectedSpace (sp7)) :=
  have _h147 : Nonempty TopologyByExample.CombSpace := condition18
  have _h148 : Nonempty (ℕ → ℕ) := condition0
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact63 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h151 : Nonempty TopologyByExample.CombSpace := condition18
  have _h152 : Nonempty (ℕ → ℕ) := condition0
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact64 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact65 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact66 : T1Space (sp7) :=
  propLogic48 _ _ _ Shared03.fact21 Shared02.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact67 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact68 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic21 _ _ _ fact66 fact67 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact69 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact39 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact70 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact45 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact71 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact46 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact72 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact53 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact73 : ¬(DiscreteTopology (sp7)) :=
  propLogic50 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact74 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact40 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact75 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic48 _ _ _ Shared03.fact22 Shared02.fact41 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact76 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact77 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact62 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact78 : ¬(CompactSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact79 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact80 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact57 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact81 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact82 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic54 _ _ _ Shared03.fact30 Shared02.fact46 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact83 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h193 : Nonempty TopologyByExample.CombSpace := condition18
  have _h194 : Nonempty (ℕ → ℕ) := condition0
  propLogic191 _ _ _ _ _ Shared03.fact39 Shared02.fact40 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ Shared03.fact43 Shared02.fact56 Shared03.fact34 Shared02.fact45 Shared03.fact17 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact84 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact87 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact88 : SecondCountableTopology (sp7) :=
  propLogic48 _ _ _ Shared03.fact14 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact89 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic51 _ _ _ Shared03.fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h209 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h204 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact88 fact89 h209
  exact h204
private theorem fact91 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact23 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact92 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact24 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact93 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact25 Shared02.fact22 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact94 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic17 _ _ _ Shared03.fact35 Shared03.fact24 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
private theorem fact95 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic48 _ _ _ fact94 Shared02.fact62 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact96 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact8 Shared02.fact8 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact97 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact43 Shared02.fact56 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact98 : ¬(PreconnectedSpace (sp5)) :=
  have _h225 : Nonempty (ℕ → Bool) := condition17
  have _h226 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic61 _ _ _ Shared00.fact50 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h229 : Nonempty (ℕ → Bool) := condition17
  have _h230 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic61 _ _ _ Shared00.fact52 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h233 : Nonempty (ℕ → Bool) := condition17
  have _h234 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic61 _ _ _ Shared03.fact324 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact101 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  have _h237 : Nonempty (ℕ → Bool) := condition17
  have _h238 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic96 _ _ _ Shared00.fact43 («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic96 _ _ _ Shared00.fact67 («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h243 : Nonempty (ℕ → Bool) := condition17
  have _h244 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic61 _ _ _ Shared03.fact380 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : ¬(DiscreteTopology (sp5)) :=
  have _h247 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic84 _ _ Shared03.fact354 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : ¬(ContractibleSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact53 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic96 _ _ _ Shared00.fact63 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact107 : CompactSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact304 Shared03.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h256 : Nonempty (ℕ → Bool) := condition17
  have _h257 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact309 Shared03.fact10 Shared03.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h264 : Nonempty (ℕ → Bool) := condition17
  have _h265 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic96 _ _ _ Shared01.fact300 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h268 : Nonempty (ℕ → Bool) := condition17
  have _h269 : Nonempty TopologyByExample.CombSpace := condition18
  propLogic195 _ _ _ _ _ Shared03.fact5 Shared03.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem fact114 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact115 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact116 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact117 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact118 : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact119 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact120 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic16 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact122 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact123 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact124 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact125 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic9 _ _ _ fact113 fact124 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact126 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic12 _ _ _ fact117 fact125 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact127 : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact128 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact129 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem fact130 : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact131 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact132 : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem fact133 : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact134 : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact135 : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic1 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact136 : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := by
  have h304 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := inferInstance
  exact h304
private theorem fact138 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  have _h305 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := condition137
  propLogic14 _ _ fact134 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact139 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact140 : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact141 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic8 _ _ _ _ fact113 fact139 fact140 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact142 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem fact143 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact144 : LindelofSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact145 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic17 _ _ _ fact117 fact144 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic2 _ _ _ _ _ _ fact116 fact145 fact113 fact135 fact115 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact148 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h324 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h323 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) fact113 fact115 h324
  exact h323
private theorem fact150 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact151 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic4 _ _ _ _ _ fact136 fact133 fact139 fact129 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact152 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact153 : CountablyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact154 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact155 : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic13 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact156 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic5 _ _ _ _ fact152 fact155 fact133 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact157 : NormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic13 _ _ _ fact132 fact118 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact158 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic17 _ _ _ fact157 fact152 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact159 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic6 _ _ Shared03.fact15 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
private theorem fact160 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact159 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty (sp2) := by
  have h347 : Nonempty (sp5) := condition19
  let : Nonempty (sp5) := h347
  have h346 : Nonempty (sp2) := inferInstance
  exact h346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty Bool := by
  have h350 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h350
  have h349 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h350
    exact (inferInstance))
  exact h349
private theorem fact163 : ¬(PreconnectedSpace (sp1)) :=
  have _h348 : Nonempty (sp2) := condition161
  have _h351 : Nonempty Bool := condition162
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h354 : Nonempty (sp2) := condition161
  have _h355 : Nonempty Bool := condition162
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact165 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact22 («conditional_rule.sum-locally-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact166 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact167 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic51 _ _ _ fact24 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp2)) (Y := (Bool)))
private theorem fact168 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact167 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact27 («conditional_rule.sum-totally-path-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact170 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact29 («conditional_rule.sum-totally-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-totally-separated» (X := (sp2)) (Y := (Bool)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact33 («conditional_rule.sum-zero-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.sum-scattered» (X := (sp2)) (Y := (Bool)))
private theorem fact174 : ¬(DiscreteTopology (sp1)) :=
  propLogic51 _ _ _ fact35 («conditional_rule.sum-discrete» (X := (sp2)) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic51 _ _ _ fact37 («conditional_rule.sum-punctiform» (X := (sp2)) (Y := (Bool)))
private theorem fact176 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact177 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact178 : ¬(CompactSpace (sp1)) :=
  propLogic51 _ _ _ fact40 («conditional_rule.sum-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact179 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact41 («conditional_rule.sum-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact180 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact42 («conditional_rule.sum-sigma-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact182 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic110 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h394 : Nonempty (sp2) := condition161
  have _h395 : Nonempty Bool := condition162
  propLogic149 _ _ _ fact22 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp2)) (Y := (Bool)))
private theorem fact184 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic196 _ _ _ _ _ _ _ _ _ _ fact61 Shared03.fact328 fact45 Shared03.fact306 fact49 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp2)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact187 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact188 : SecondCountableTopology (sp1) :=
  propLogic48 _ _ _ fact52 Shared03.fact327 («conditional_rule.sum-second-countable» (X := (sp2)) (Y := (Bool)))
private theorem fact189 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic51 _ _ _ fact54 («conditional_rule.sum-embeddable-in-real-line» (X := (sp2)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h410 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h405 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact188 fact189 h410
  exact h405
private theorem fact191 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic48 _ _ _ fact56 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := (sp2)) (Y := (Bool)))
private theorem fact192 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic48 _ _ _ fact57 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact193 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic48 _ _ _ fact58 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact194 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic48 _ _ _ fact59 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact195 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic48 _ _ _ fact60 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (sp2)) (Y := (Bool)))
private theorem fact196 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic48 _ _ _ fact61 Shared03.fact328 («conditional_rule.sum-separable» (X := (sp2)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition197 : Nonempty TopologyByExample.MetricFan := by
  have h425 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h425
private theorem fact198 : ¬(PreconnectedSpace (sp0)) :=
  have _h424 : Nonempty (sp5) := condition19
  have _h426 : Nonempty TopologyByExample.MetricFan := condition197
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact199 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h429 : Nonempty (sp5) := condition19
  have _h430 : Nonempty TopologyByExample.MetricFan := condition197
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact200 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact244 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact201 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact202 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic51 _ _ _ Shared01.fact242 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact203 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact202 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact204 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact26 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact205 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact206 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic51 _ _ _ fact32 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact208 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic51 _ _ _ fact103 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact209 : ¬(DiscreteTopology (sp0)) :=
  propLogic50 _ _ _ Shared02.fact232 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact210 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic51 _ _ _ fact36 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact211 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact212 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact213 : ¬(CompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact219 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact214 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact213 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact215 : SigmaCompactSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact265 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact216 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact245 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact217 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic110 _ _ _ Shared02.fact241 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact218 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h469 : Nonempty (sp5) := condition19
  have _h470 : Nonempty TopologyByExample.MetricFan := condition197
  propLogic191 _ _ _ _ _ fact28 Shared02.fact247 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact219 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact218 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact220 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic172 _ _ _ _ _ _ _ Shared01.fact259 Shared02.fact234 Shared02.fact220 Shared02.fact232 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact221 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact222 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic56 _ _ _ Shared02.fact250 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact223 : SecondCountableTopology (sp0) :=
  propLogic48 _ _ _ Shared01.fact259 Shared02.fact234 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact224 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic51 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h485 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h480 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact223 fact224 h485
  exact h480
private theorem fact226 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact221 Shared02.fact231 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact227 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact222 Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact228 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact215 Shared02.fact227 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact266 Shared02.fact256 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact230 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact201 Shared02.fact222 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
private theorem fact231 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic48 _ _ _ Shared01.fact263 Shared02.fact251 («conditional_rule.sum-separable» (X := (sp5)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition232 : Nonempty ℕ := by
  have h501 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h501
  have h500 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h501
    exact (inferInstance))
  exact h500
private theorem fact233 : ¬(PreconnectedSpace (sp4)) :=
  have _h499 : Nonempty (sp5) := condition19
  have _h502 : Nonempty ℕ := condition232
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h505 : Nonempty (sp5) := condition19
  have _h506 : Nonempty ℕ := condition232
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (ℕ)))
private theorem fact235 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic51 _ _ _ fact100 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (ℕ)))
private theorem fact236 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact237 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic51 _ _ _ Shared01.fact242 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (ℕ)))
private theorem fact238 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact237 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact239 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic51 _ _ _ fact26 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (ℕ)))
private theorem fact240 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic51 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (ℕ)))
private theorem fact241 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (ℕ)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic51 _ _ _ fact32 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic51 _ _ _ fact103 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (ℕ)))
private theorem fact244 : ¬(DiscreteTopology (sp4)) :=
  propLogic51 _ _ _ fact104 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (ℕ)))
private theorem fact245 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic51 _ _ _ fact36 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (ℕ)))
private theorem fact246 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact247 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact248 : ¬(CompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared02.fact4 («conditional_rule.sum-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact249 : LocallyCompactSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact248 Shared02.fact344 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact250 : SigmaCompactSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact265 Shared02.fact364 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared02.fact354 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (ℕ)))
private theorem fact252 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic110 _ _ _ Shared02.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (ℕ)))
private theorem fact253 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h545 : Nonempty (sp5) := condition19
  have _h546 : Nonempty ℕ := condition232
  propLogic149 _ _ _ fact100 Shared02.fact343 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (ℕ)))
private theorem fact254 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic196 _ _ _ _ _ _ _ _ _ _ Shared01.fact263 Shared02.fact55 Shared01.fact243 Shared02.fact3 fact48 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp5)) (Y := (ℕ)))
private theorem fact256 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact257 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic56 _ _ _ Shared01.fact140 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (ℕ)))
private theorem fact258 : SecondCountableTopology (sp4) :=
  propLogic48 _ _ _ Shared01.fact259 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (ℕ)))
private theorem fact259 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic51 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h561 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h556 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact258 fact259 h561
  exact h556
private theorem fact261 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact221 Shared02.fact319 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (ℕ)))
private theorem fact262 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact222 Shared02.fact325 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact263 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact215 Shared02.fact315 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact264 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact266 Shared02.fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (ℕ)))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact201 Shared02.fact7 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (ℕ)))
private theorem fact266 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic48 _ _ _ Shared01.fact263 Shared02.fact55 («conditional_rule.sum-separable» (X := (sp5)) (Y := (ℕ)))
private theorem fact267 : ¬(PreconnectedSpace (sp9)) :=
  have _h575 : Nonempty TopologyByExample.CombSpace := condition18
  have _h576 : Nonempty ℕ := condition232
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact268 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h579 : Nonempty TopologyByExample.CombSpace := condition18
  have _h580 : Nonempty ℕ := condition232
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact269 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact1 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact271 : T1Space (sp9) :=
  propLogic48 _ _ _ Shared03.fact21 Shared02.fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact272 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact273 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic21 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact274 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact39 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact275 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact45 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact46 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact277 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact42 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact278 : ¬(DiscreteTopology (sp9)) :=
  propLogic51 _ _ _ Shared03.fact2 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact40 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact280 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic48 _ _ _ Shared03.fact22 Shared02.fact328 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact281 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact282 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact283 : ¬(CompactSpace (sp9)) :=
  propLogic50 _ _ _ Shared02.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact284 : LocallyCompactSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact34 Shared02.fact344 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact285 : SigmaCompactSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact18 Shared02.fact364 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact286 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact287 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic110 _ _ _ Shared02.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h621 : Nonempty TopologyByExample.CombSpace := condition18
  have _h622 : Nonempty ℕ := condition232
  propLogic149 _ _ _ Shared03.fact1 Shared02.fact343 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact289 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact290 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic196 _ _ _ _ _ _ _ _ _ _ Shared03.fact43 Shared02.fact55 Shared03.fact30 Shared02.fact3 Shared03.fact17 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact291 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact292 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic120 _ _ _ Shared03.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact293 : SecondCountableTopology (sp9) :=
  propLogic48 _ _ _ Shared03.fact14 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact294 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic51 _ _ _ Shared03.fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h637 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h632 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact293 fact294 h637
  exact h632
private theorem fact296 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact23 Shared02.fact319 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact297 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact24 Shared02.fact325 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact298 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact25 Shared02.fact315 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact299 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic48 _ _ _ fact94 Shared02.fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact300 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact8 Shared02.fact7 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact301 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact43 Shared02.fact55 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact302 : ¬(PreconnectedSpace (sp3)) :=
  have _h651 : Nonempty (sp5) := condition19
  have _h652 : Nonempty Bool := condition162
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h655 : Nonempty (sp5) := condition19
  have _h656 : Nonempty Bool := condition162
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact304 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact100 («conditional_rule.sum-locally-connected» (X := (sp5)) (Y := (Bool)))
private theorem fact305 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact306 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic51 _ _ _ Shared01.fact242 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp5)) (Y := (Bool)))
private theorem fact307 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact308 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact26 («conditional_rule.sum-totally-path-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact309 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (sp5)) (Y := (Bool)))
private theorem fact310 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-totally-separated» (X := (sp5)) (Y := (Bool)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic51 _ _ _ fact32 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic51 _ _ _ fact103 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Bool)))
private theorem fact313 : ¬(DiscreteTopology (sp3)) :=
  propLogic51 _ _ _ fact104 («conditional_rule.sum-discrete» (X := (sp5)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic51 _ _ _ fact36 («conditional_rule.sum-punctiform» (X := (sp5)) (Y := (Bool)))
private theorem fact315 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact316 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact317 : CompactSpace (sp3) :=
  propLogic48 _ _ _ fact107 Shared03.fact303 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact318 : LocallyCompactSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact248 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact319 : SigmaCompactSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact265 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact321 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic110 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact322 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h695 : Nonempty (sp5) := condition19
  have _h696 : Nonempty Bool := condition162
  propLogic149 _ _ _ fact100 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp5)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact322 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact324 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic196 _ _ _ _ _ _ _ _ _ _ Shared01.fact263 Shared03.fact328 Shared01.fact243 Shared03.fact306 fact48 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp5)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact323 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact326 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic56 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (sp5)) (Y := (Bool)))
private theorem fact327 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ fact107 Shared03.fact303 fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic51 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (sp5)) (Y := (Bool)))
private theorem fact329 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact221 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := (sp5)) (Y := (Bool)))
private theorem fact330 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact222 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact331 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact215 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact332 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact266 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp5)) (Y := (Bool)))
private theorem fact333 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact201 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (sp5)) (Y := (Bool)))
private theorem fact334 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic48 _ _ _ Shared01.fact263 Shared03.fact328 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Bool)))
private theorem fact335 : ¬(PreconnectedSpace (sp8)) :=
  have _h723 : Nonempty TopologyByExample.CombSpace := condition18
  have _h724 : Nonempty Bool := condition162
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact336 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h727 : Nonempty TopologyByExample.CombSpace := condition18
  have _h728 : Nonempty Bool := condition162
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact337 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact1 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact339 : T1Space (sp8) :=
  propLogic58 _ _ _ Shared03.fact21 Shared03.fact391 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact340 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic21 _ _ _ fact339 fact340 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact342 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact39 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact343 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact45 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact46 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact42 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact346 : ¬(DiscreteTopology (sp8)) :=
  propLogic61 _ _ _ Shared03.fact2 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact347 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact40 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact348 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic58 _ _ _ Shared03.fact22 Shared02.fact185 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact349 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact350 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact335 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact351 : CompactSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact5 Shared03.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact352 : LocallyCompactSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact34 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact353 : SigmaCompactSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact18 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact355 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic62 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact356 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h769 : Nonempty TopologyByExample.CombSpace := condition18
  have _h770 : Nonempty Bool := condition162
  propLogic138 _ _ _ Shared03.fact1 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact357 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact358 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic104 _ _ _ _ _ _ _ _ _ _ Shared03.fact43 Shared03.fact328 Shared03.fact30 Shared03.fact306 Shared03.fact17 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact359 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact360 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic96 _ _ _ Shared03.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact361 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ Shared03.fact5 Shared03.fact303 Shared03.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact362 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic61 _ _ _ Shared03.fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact363 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact23 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact364 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact24 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact365 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact25 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact366 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic58 _ _ _ fact94 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact367 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact8 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact368 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic58 _ _ _ Shared03.fact43 Shared03.fact328 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact369 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
private theorem fact370 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact371 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
private theorem fact372 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact369 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact373 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact372 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact374 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
private theorem fact375 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact376 : ¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact377 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.metrizable_closure
private theorem fact378 : T2Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact379 : T1Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact378 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact380 : T0Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact381 : ¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic15 _ _ _ fact380 fact376 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact382 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic16 _ _ _ fact379 fact375 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact383 : ¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact384 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact385 : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.compact_closure
private theorem fact386 : CountablyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact387 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact388 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic13 _ _ _ fact386 fact387 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact389 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder := TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h828 : (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h821 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic60 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact388 fact389 h828
    exact h821
private theorem fact391 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact392 : ¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact393 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact394 : RegularSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact395 : WeaklyLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact396 : LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic1 _ _ _ fact394 fact395 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact397 : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact398 : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
private theorem fact399 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic107 _ _ fact398 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact400 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic35 _ _ _ fact398 fact383 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact401 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact402 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic197 _ _ _ _ fact385 fact390 fact375 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact403 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact404 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic112 _ _ _ fact390 fact384 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)) (h2 := h2))
private theorem fact405 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact406 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact407 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h862 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h861 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) fact389 h862
    exact h861
private theorem fact409 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic33 _ _ _ _ fact388 fact408 fact407 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact410 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic1 _ _ _ fact377 fact395 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact411 : TopologicalSpace.SeparableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact2, fact3, Shared01.fact510, fact4, fact5, Shared01.fact523, Shared01.fact522, Shared01.fact525, Shared01.fact536, Shared01.fact514, Shared01.fact497, Shared01.fact512, Shared01.fact502, fact6, fact7, Shared01.fact473, Shared01.fact507, Shared01.fact519, fact8, Shared01.fact505, fact9, fact10, Shared01.fact487, fact11, fact12, fact13, Shared01.fact499, Shared01.fact494, Shared01.fact500, Shared01.fact491, Shared01.fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact2) (dec_false fact3) (dec_false Shared01.fact510) (dec_false fact4) (dec_false fact5) (dec_false Shared01.fact523) (dec_false Shared01.fact522) (dec_false Shared01.fact525) (dec_false Shared01.fact536) (dec_false Shared01.fact514) (dec_false Shared01.fact497) (dec_false Shared01.fact512) (dec_false Shared01.fact502) (dec_false fact6) (dec_false fact7) (dec_false Shared01.fact473) (dec_false Shared01.fact507) (dec_false Shared01.fact519) (dec_false fact8) (dec_false Shared01.fact505) (dec_false fact9) (dec_false fact10) (dec_false Shared01.fact487) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false Shared01.fact499) (dec_false Shared01.fact494) (dec_false Shared01.fact500) (dec_true Shared01.fact491) (dec_true Shared01.fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨Shared01.fact476, Shared01.fact517⟩, realises57⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨Shared02.fact63, Shared02.fact70, Shared02.fact76, Shared02.fact64, Shared02.fact81, Shared02.fact95, Shared02.fact96, Shared02.fact100, Shared02.fact102, Shared02.fact97, Shared02.fact77, Shared02.fact91, Shared02.fact80, Shared02.fact71, Shared02.fact79, Shared02.fact65, Shared02.fact88, Shared02.fact99, Shared02.fact90, Shared02.fact82, fact14, fact15, Shared02.fact72, fact16, Shared02.fact92, Shared02.fact85, Shared02.fact78, Shared02.fact75, Shared02.fact74, Shared02.fact73, Shared02.fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false Shared02.fact63) (dec_false Shared02.fact70) (dec_false Shared02.fact76) (dec_false Shared02.fact64) (dec_false Shared02.fact81) (dec_false Shared02.fact95) (dec_false Shared02.fact96) (dec_false Shared02.fact100) (dec_false Shared02.fact102) (dec_false Shared02.fact97) (dec_false Shared02.fact77) (dec_false Shared02.fact91) (dec_false Shared02.fact80) (dec_false Shared02.fact71) (dec_false Shared02.fact79) (dec_true Shared02.fact65) (dec_true Shared02.fact88) (dec_true Shared02.fact99) (dec_false Shared02.fact90) (dec_false Shared02.fact82) (dec_false fact14) (dec_false fact15) (dec_false Shared02.fact72) (dec_false fact16) (dec_false Shared02.fact92) (dec_false Shared02.fact85) (dec_false Shared02.fact78) (dec_false Shared02.fact75) (dec_false Shared02.fact74) (dec_true Shared02.fact73) (dec_true Shared02.fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨Shared02.fact66, Shared02.fact98⟩, realises62⟩
-- 0000000000000000000000000001111: sum(product(cantor-set, comb-space), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) := ⟨fact20, fact21, fact22, fact23, fact25, fact27, fact29, fact31, fact33, fact34, fact35, fact37, fact24, fact38, fact39, fact40, fact41, fact42, fact44, fact45, fact46, fact47, fact49, fact50, fact51, fact55, fact54, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  Core.mk_realises 2013265920 (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact37) (dec_false fact24) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact55) (dec_false fact54) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact60, fact61⟩, realises102⟩
-- 0000000000001000000000000001111: sum(comb-space, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) := ⟨fact62, fact63, fact64, fact65, fact68, fact67, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact90, fact89, fact91, fact92, fact93, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  Core.mk_realises 2013270016 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact68) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact90) (dec_false fact89) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_true fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact96, fact97⟩, realises104⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact98, fact99, fact100, fact101, fact102, fact26, fact28, fact30, fact32, fact103, fact104, fact36, Shared01.fact242, fact105, fact106, fact107, Shared01.fact248, Shared01.fact265, fact43, Shared01.fact243, fact108, fact109, fact48, fact110, fact111, fact112, fact53, Shared01.fact221, Shared01.fact222, Shared01.fact215, Shared01.fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact103) (dec_false fact104) (dec_false fact36) (dec_false Shared01.fact242) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true Shared01.fact248) (dec_true Shared01.fact265) (dec_false fact43) (dec_false Shared01.fact243) (dec_false fact108) (dec_false fact109) (dec_false fact48) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact53) (dec_true Shared01.fact221) (dec_true Shared01.fact222) (dec_true Shared01.fact215) (dec_true Shared01.fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨Shared01.fact201, Shared01.fact263⟩, realises115⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨fact113, fact114, fact115, fact120, fact121, fact119, fact122, fact123, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact135, fact136, fact138, fact141, fact142, fact143, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact156, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact120) (dec_false fact121) (dec_false fact119) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_true fact135) (dec_true fact136) (dec_false fact138) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_true fact152) (dec_true fact156) (dec_true fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact116, fact145⟩, realises122⟩
-- 1100000000001111110000000001111: comb-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (PreconnectedSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace) ∧ (¬(LocallyConnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CombSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace)) ∧ (¬(DiscreteTopology TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace) ∧ (ContractibleSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CombSpace) ∧ (CompactSpace TopologyByExample.CombSpace) ∧ (LocallyCompactSpace TopologyByExample.CombSpace) ∧ (SigmaCompactSpace TopologyByExample.CombSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace) := ⟨Shared03.fact10, Shared03.fact38, Shared03.fact1, Shared03.fact4, Shared03.fact29, Shared03.fact44, Shared03.fact39, Shared03.fact45, Shared03.fact46, Shared03.fact42, Shared03.fact2, Shared03.fact40, Shared03.fact22, Shared03.fact11, Shared03.fact9, Shared03.fact5, Shared03.fact34, Shared03.fact18, Shared03.fact37, Shared03.fact30, Shared03.fact15, fact159, Shared03.fact17, fact160, Shared03.fact41, Shared03.fact33, Shared03.fact28, Shared03.fact23, Shared03.fact24, Shared03.fact25, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.CombSpace) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared03.fact10) (dec_true Shared03.fact38) (dec_false Shared03.fact1) (dec_false Shared03.fact4) (dec_false Shared03.fact29) (dec_false Shared03.fact44) (dec_false Shared03.fact39) (dec_false Shared03.fact45) (dec_false Shared03.fact46) (dec_false Shared03.fact42) (dec_false Shared03.fact2) (dec_false Shared03.fact40) (dec_true Shared03.fact22) (dec_true Shared03.fact11) (dec_true Shared03.fact9) (dec_true Shared03.fact5) (dec_true Shared03.fact34) (dec_true Shared03.fact18) (dec_false Shared03.fact37) (dec_false Shared03.fact30) (dec_false Shared03.fact15) (dec_false fact159) (dec_false Shared03.fact17) (dec_false fact160) (dec_false Shared03.fact41) (dec_false Shared03.fact33) (dec_false Shared03.fact28) (dec_true Shared03.fact23) (dec_true Shared03.fact24) (dec_true Shared03.fact25) (dec_true fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CombSpace), inferInstance, ⟨Shared03.fact8, Shared03.fact43⟩, realises124⟩
-- 0000000000000000000100000001111: sum(sum(product(cantor-set, comb-space), baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact163, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact167, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact190, fact189, fact191, fact192, fact193, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  Core.mk_realises 2013790208 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact167) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact190) (dec_false fact189) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact195, fact196⟩, realises126⟩
-- 0000000000000000010100000001111: sum(product(cantor-set, comb-space), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) := ⟨fact198, fact199, fact200, fact201, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact202, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact225, fact224, fact226, fact227, fact228, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  Core.mk_realises 2013921280 (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact202) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact225) (dec_false fact224) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact230, fact231⟩, realises131⟩
-- 0000000000000000110100000001111: sum(product(cantor-set, comb-space), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) := ⟨fact233, fact234, fact235, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact237, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact260, fact259, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  Core.mk_realises 2013986816 (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact237) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact260) (dec_false fact259) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), inferInstance, ⟨fact265, fact266⟩, realises134⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨fact267, fact268, fact269, fact270, fact273, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact295, fact294, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact273) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact295) (dec_false fact294) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨fact300, fact301⟩, realises136⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact302, fact303, fact304, fact305, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact306, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact306) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact333, fact334⟩, realises138⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact335, fact336, fact337, fact338, fact341, fact340, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact341) (dec_false fact340) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_true fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact367, fact368⟩, realises140⟩
-- 0000000000001001110100000111111: closure-fourteen-set-example
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := ⟨fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact381, fact382, fact383, fact384, fact391, fact392, fact393, fact385, fact396, fact397, fact399, fact398, fact400, fact401, fact402, fact403, fact404, fact389, fact390, fact405, fact406, fact407, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.ClosureComplementSubsets.ClosureSpace) = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  Core.mk_realises 2114686976 (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_true fact385) (dec_true fact396) (dec_true fact397) (dec_false fact399) (dec_true fact398) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact389) (dec_true fact390) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_true fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosureComplementSubsets.ClosureSpace), inferInstance, ⟨fact410, fact411⟩, realises172⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
