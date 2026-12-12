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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesCore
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp1 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp3 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp4 := (ℕ → Bool) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := (ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))
private noncomputable abbrev sp7 := ((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp8 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.DisjointCubes := by
  have h2 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h4 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp1)) :=
  have _h3 : Nonempty TopologyByExample.DisjointCubes := condition0
  have _h5 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h8 : Nonempty TopologyByExample.DisjointCubes := condition0
  have _h9 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact4 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact5 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact6 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact7 : LocallyConnectedSpace (sp1) :=
  propLogic50 _ _ _ Shared03.fact262 fact6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact9 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic53 _ _ _ Shared03.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact10 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact11 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact275 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact14 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact272 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact16 : ¬(DiscreteTopology (sp1)) :=
  propLogic53 _ _ _ Shared03.fact255 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact17 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact267 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact18 : ¬(ContractibleSpace (sp1)) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact19 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact20 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact21 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact22 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact23 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact24 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact25 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic47 _ _ _ fact24 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact26 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact27 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic98 _ _ fact27 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact29 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic66 _ _ _ Shared03.fact258 fact28 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h56 : Nonempty TopologyByExample.DisjointCubes := condition0
  have _h57 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1
  propLogic135 _ _ _ _ _ Shared03.fact261 fact22 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact32 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact33 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ Shared03.fact273 fact33 Shared03.fact261 fact27 Shared03.fact251 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact36 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic118 _ _ _ Shared03.fact268 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact37 : SecondCountableTopology (sp1) :=
  propLogic50 _ _ _ Shared03.fact259 fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact38 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic53 _ _ _ Shared03.fact256 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h74 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h69 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact37 fact38 h74
  exact h69
private theorem fact40 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact254 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact41 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact253 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact42 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact43 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared03.fact252 fact42 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact45 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact46 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact47 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact48 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic17 _ _ _ _ fact32 fact47 fact42 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact49 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared03.fact277 fact48 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic50 _ _ _ Shared03.fact247 fact44 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact51 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic50 _ _ _ Shared03.fact273 fact33 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h97 : Nonempty TopologyByExample.DisjointCubes := condition0
  let : Nonempty TopologyByExample.DisjointCubes := h97
  have h96 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h96
private theorem fact53 : ¬(PreconnectedSpace (sp0)) :=
  have _h98 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition52
  have _h99 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1
  propLogic116 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact54 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h102 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition52
  have _h103 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact55 : LocallyConnectedSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact346 fact6 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact56 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact57 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ fact57 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact59 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact60 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ _ fact5 fact60 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact61 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact63 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact64 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact63 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact65 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact66 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ fact65 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact67 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact68 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact69 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact70 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact71 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact72 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic18 _ _ _ fact69 fact71 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact72 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact74 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ _ fact32 fact24 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact75 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ fact74 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact76 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ fact60 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact77 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact78 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ fact77 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact79 : ¬(ContractibleSpace (sp0)) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact80 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact81 : ¬(CompactSpace (sp0)) :=
  propLogic47 _ _ _ fact70 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact82 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact22 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact83 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact24 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact84 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact350 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact85 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic170 _ _ _ Shared00.fact338 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact86 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h164 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition52
  have _h165 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1
  propLogic135 _ _ _ _ _ Shared00.fact343 fact22 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact87 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ Shared00.fact352 fact33 Shared00.fact343 fact27 Shared00.fact327 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact89 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact91 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic119 _ _ _ fact90 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact92 : SecondCountableTopology (sp0) :=
  propLogic50 _ _ _ Shared00.fact351 fact32 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact94 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ fact93 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h180 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h175 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact92 fact94 h180
  exact h175
private theorem fact96 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact333 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact97 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact334 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact98 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact330 fact42 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact99 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact362 fact48 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact100 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact319 fact44 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact101 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact352 fact33 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty ℝ := by
  have h195 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty (ℝ × ℝ) := by
  have h196 : Nonempty ℝ := condition102
  let : Nonempty ℝ := h196
  have h197 : Nonempty ℝ := condition102
  let : Nonempty ℝ := h197
  have h194 : Nonempty (ℝ × ℝ) := inferInstance
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty (ℕ → ℕ) := by
  have h199 : Nonempty (ℕ → ℕ) := inferInstance
  exact h199
private theorem fact105 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h198 : Nonempty (ℝ × ℝ) := condition103
  have _h200 : Nonempty (ℕ → ℕ) := condition104
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact106 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h203 : Nonempty (ℝ × ℝ) := condition103
  have _h204 : Nonempty (ℕ → ℕ) := condition104
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact107 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic27 _ _ _ Shared03.fact83 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact108 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact109 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact110 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact110 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact147 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact112 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact113 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact149 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact114 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact115 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic27 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact116 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic27 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact117 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact132 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact119 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact120 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic27 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact121 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic27 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact122 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic27 _ _ _ Shared03.fact92 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact123 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact124 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic39 _ _ _ Shared02.fact115 Shared03.fact80 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have _h243 : Nonempty (ℝ × ℝ) := condition103
  have _h244 : Nonempty (ℕ → ℕ) := condition104
  propLogic240 _ _ _ Shared02.fact121 Shared03.fact83 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact127 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic29 _ _ _ Shared02.fact99 Shared03.fact56 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact129 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic35 _ _ _ Shared03.fact87 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact130 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic44 _ _ _ Shared02.fact138 Shared03.fact62 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact131 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h259 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
  have h254 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) fact130 fact131 h259
  exact h254
private theorem fact133 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared02.fact103 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact134 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic44 _ _ _ Shared02.fact109 Shared03.fact70 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact135 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic44 _ _ _ Shared02.fact102 Shared03.fact59 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact136 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic44 _ _ _ Shared02.fact150 Shared03.fact97 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact137 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic44 _ _ _ Shared02.fact95 Shared03.fact44 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact138 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic44 _ _ _ Shared02.fact140 Shared03.fact91 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty (ℕ → Bool) := by
  have h274 : Nonempty (ℕ → Bool) := inferInstance
  exact h274
private theorem fact140 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h273 : Nonempty (ℝ × ℝ) := condition103
  have _h275 : Nonempty (ℕ → Bool) := condition139
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h278 : Nonempty (ℝ × ℝ) := condition103
  have _h279 : Nonempty (ℕ → Bool) := condition139
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact143 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ Shared00.fact444 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact144 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact145 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact146 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic27 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact147 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic39 _ _ _ Shared02.fact115 Shared03.fact127 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact148 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h294 : Nonempty (ℝ × ℝ) := condition103
  have _h295 : Nonempty (ℕ → Bool) := condition139
  propLogic240 _ _ _ Shared02.fact121 Shared03.fact133 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact149 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact151 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic35 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h304 : Nonempty (ℕ → Bool) := condition139
  propLogic168 _ _ _ _ _ Shared02.fact98 Shared02.fact116 Shared03.fact104 Shared02.fact93 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := by
  have h308 : Nonempty (ℝ × ℝ) := condition103
  let : Nonempty (ℝ × ℝ) := h308
  have h307 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  exact h307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition154 : Nonempty Bool := by
  have h311 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h311
  have h310 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h311
    exact (inferInstance))
  exact h310
private theorem fact155 : ¬(PreconnectedSpace (sp7)) :=
  have _h309 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition153
  have _h312 : Nonempty Bool := condition154
  propLogic116 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h315 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition153
  have _h316 : Nonempty Bool := condition154
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact157 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic53 _ _ _ fact107 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact159 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic53 _ _ _ fact109 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact160 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact161 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic53 _ _ _ fact111 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact162 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic53 _ _ _ fact112 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact163 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic53 _ _ _ fact113 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic53 _ _ _ fact114 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact165 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic53 _ _ _ fact115 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact166 : ¬(DiscreteTopology (sp7)) :=
  propLogic53 _ _ _ fact116 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact167 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic53 _ _ _ fact117 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact168 : ¬(ContractibleSpace (sp7)) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact169 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact170 : ¬(CompactSpace (sp7)) :=
  propLogic53 _ _ _ fact120 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact171 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic53 _ _ _ fact121 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact172 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic53 _ _ _ fact122 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic47 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact174 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic55 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h355 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := condition153
  have _h356 : Nonempty Bool := condition154
  propLogic149 _ _ _ fact107 Shared02.fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact177 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic12 _ _ _ fact127 Shared03.fact139 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact179 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic119 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact180 : SecondCountableTopology (sp7) :=
  propLogic50 _ _ _ fact130 Shared03.fact148 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic53 _ _ _ fact131 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h371 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h366 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact180 fact181 h371
  exact h366
private theorem fact183 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic53 _ _ _ fact133 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact184 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic50 _ _ _ fact134 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact185 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic50 _ _ _ fact135 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic50 _ _ _ fact136 Shared02.fact45 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic50 _ _ _ fact137 Shared03.fact99 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact188 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic50 _ _ _ fact138 Shared03.fact152 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact189 : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic63 _ _ Shared03.fact326 Shared03.fact326 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact190 : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  propLogic183 _ _ Shared03.fact335 Shared03.fact335 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact191 : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic3 _ _ Shared02.fact110 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × ℝ)))
private theorem fact192 : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem fact193 : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic65 _ _ Shared03.fact333 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h393 : (SecondCountableTopology (ℝ × ℝ)) → (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : SecondCountableTopology (ℝ × ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
  have h392 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (SecondCountableTopology (ℝ × ℝ)) Shared02.fact138 Shared02.fact108 h393
  exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition195 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h396 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h396
private theorem fact196 : ¬(PreconnectedSpace (sp2)) :=
  have _h395 : Nonempty (ℕ → Bool) := condition139
  have _h397 : Nonempty TopologyByExample.OpenRigidDendrite := condition195
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact197 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h400 : Nonempty (ℕ → Bool) := condition139
  have _h401 : Nonempty TopologyByExample.OpenRigidDendrite := condition195
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact198 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact199 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact200 : T1Space (sp2) :=
  propLogic44 _ _ _ Shared03.fact160 Shared01.fact222 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact201 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic27 _ _ _ Shared01.fact239 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact202 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact200 fact201 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact203 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic27 _ _ _ Shared01.fact243 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact204 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic27 _ _ _ Shared01.fact244 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic27 _ _ _ Shared01.fact246 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact206 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact207 : ¬(DiscreteTopology (sp2)) :=
  propLogic36 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact208 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic27 _ _ _ Shared01.fact240 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact209 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic44 _ _ _ Shared03.fact123 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact210 : ¬(ContractibleSpace (sp2)) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact211 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact212 : ¬(CompactSpace (sp2)) :=
  propLogic27 _ _ _ Shared01.fact209 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact213 : LocallyCompactSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact132 Shared01.fact216 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact214 : SigmaCompactSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact154 Shared01.fact218 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact215 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact216 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic39 _ _ _ Shared03.fact127 Shared01.fact234 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h443 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h443
private theorem fact218 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h442 : Nonempty (ℕ → Bool) := condition139
  have _h444 : Nontrivial TopologyByExample.OpenRigidDendrite := condition217
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact162 Shared01.fact213 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact219 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact220 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic255 _ _ _ _ Shared01.fact207 Shared01.fact242 Shared01.fact233 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h451 : Nonempty (ℕ → Bool) := condition139
  have _h452 : Nontrivial TopologyByExample.OpenRigidDendrite := condition217
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact153 Shared01.fact242 Shared03.fact162 Shared01.fact213 fact220 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact222 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact223 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic31 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact224 : SecondCountableTopology (sp2) :=
  propLogic44 _ _ _ Shared03.fact149 Shared01.fact214 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact225 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic27 _ _ _ Shared01.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h463 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h458 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact224 fact225 h463
  exact h458
private theorem fact227 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact117 Shared01.fact224 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact228 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact119 Shared01.fact225 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact229 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact116 Shared01.fact226 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact168 Shared01.fact245 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact100 Shared01.fact210 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact232 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact153 Shared01.fact242 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact233 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic256 _ _ _ _ Shared01.fact217 Shared01.fact221 Shared01.fact233 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact234 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact235 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ Shared01.fact207 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ _ fact235 Shared01.fact230 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact238 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic257 _ _ _ Shared01.fact207 Shared01.fact233 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact239 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ _ fact238 Shared01.fact233 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nonempty Unit := by
  have h491 : Nonempty Unit := inferInstance
  exact h491
private theorem fact241 : ¬(PreconnectedSpace (sp3)) :=
  have _h492 : Nonempty Unit := condition240
  have _h493 : Nonempty TopologyByExample.OpenRigidDendrite := condition195
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact242 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h496 : Nonempty Unit := condition240
  have _h497 : Nonempty TopologyByExample.OpenRigidDendrite := condition195
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact243 : LocallyConnectedSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact294 Shared01.fact235 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact245 : T1Space (sp3) :=
  propLogic44 _ _ _ Shared03.fact303 Shared01.fact222 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact239 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact248 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact243 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact249 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact244 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact246 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact241 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact252 : ¬(DiscreteTopology (sp3)) :=
  propLogic27 _ _ _ Shared01.fact229 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact253 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact240 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact254 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic44 _ _ _ Shared03.fact290 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact255 : ¬(ContractibleSpace (sp3)) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact256 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact257 : ¬(CompactSpace (sp3)) :=
  propLogic27 _ _ _ Shared01.fact209 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact258 : LocallyCompactSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact293 Shared01.fact216 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact259 : SigmaCompactSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact302 Shared01.fact218 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact260 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact261 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic199 _ _ _ Shared03.fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h538 : Nonempty Unit := condition240
  have _h539 : Nontrivial TopologyByExample.OpenRigidDendrite := condition217
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact304 Shared01.fact213 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact264 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h544 : Nonempty Unit := condition240
  have _h545 : Nontrivial TopologyByExample.OpenRigidDendrite := condition217
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact301 Shared01.fact242 Shared03.fact304 Shared01.fact213 fact220 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact265 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact263 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact266 : TopologyByExample.RigidSpace (sp3) :=
  have _h550 : Nonempty Unit := condition240
  have _h551 : Nontrivial TopologyByExample.OpenRigidDendrite := condition217
  propLogic258 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact304 Shared01.fact213 Shared03.fact298 Shared01.fact207 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact267 : SecondCountableTopology (sp3) :=
  propLogic44 _ _ _ Shared03.fact300 Shared01.fact214 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact268 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic27 _ _ _ Shared01.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h558 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h553 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact267 fact268 h558
  exact h553
private theorem fact270 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact288 Shared01.fact224 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact271 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact289 Shared01.fact225 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact272 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact286 Shared01.fact226 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact273 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact305 Shared01.fact245 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact284 Shared01.fact210 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact275 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic44 _ _ _ Shared03.fact301 Shared01.fact242 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty TopologyByExample.MetricFan := by
  have h573 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h573
private theorem fact277 : ¬(PreconnectedSpace (sp4)) :=
  have _h572 : Nonempty (ℕ → Bool) := condition139
  have _h574 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic36 _ _ _ Shared03.fact109 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact278 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h577 : Nonempty (ℕ → Bool) := condition139
  have _h578 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic36 _ _ _ Shared03.fact137 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact279 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic136 _ _ _ Shared03.fact156 Shared02.fact85 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact280 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact281 : T0Space TopologyByExample.MetricFan :=
  propLogic1 _ _ Shared02.fact54 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact282 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic5 _ _ _ Shared02.fact58 fact281 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact283 : TotallySeparatedSpace (sp4) :=
  propLogic29 _ _ _ Shared03.fact167 fact282 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact284 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared02.fact86 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact285 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic29 _ _ _ Shared03.fact142 fact284 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact286 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  have _h595 : Nonempty (ℕ → Bool) := condition139
  have _h596 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic84 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact123 Shared02.fact50 Shared02.fact86 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(ContractibleSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact112 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact288 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic31 _ _ _ Shared03.fact122 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact289 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h604 : Nonempty (ℕ → Bool) := condition139
  have _h605 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic27 _ _ _ Shared02.fact52 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic120 _ _ _ fact289 Shared01.fact390 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact292 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact293 : T1Space (sp4) :=
  propLogic29 _ _ _ Shared03.fact160 Shared02.fact70 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h615 : (ZeroDimensionalSpace (sp4)) → (SecondCountableTopology (sp4)) → (T1Space (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp4
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp4) := h1
      let : SecondCountableTopology (sp4) := h2
      let : T1Space (sp4) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)
    have h612 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic58 (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) (T1Space (sp4)) (ZeroDimensionalSpace (sp4)) Shared01.fact375 Shared01.fact363 fact293 h615
    exact h612
private theorem fact295 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic58 _ _ _ _ Shared01.fact375 Shared01.fact363 fact293 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp4)))
private theorem fact296 : ¬(PreconnectedSpace (sp5)) :=
  have _h619 : Nonempty (ℕ → Bool) := condition139
  have _h620 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact297 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h623 : Nonempty (ℕ → Bool) := condition139
  have _h624 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact298 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact299 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact300 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact301 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact164 Shared02.fact87 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact302 : TotallyDisconnectedSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact162 Shared02.fact86 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : TotallySeparatedSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact167 fact282 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : ZeroDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact147 Shared02.fact58 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact305 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic36 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact306 : ¬(DiscreteTopology (sp5)) :=
  propLogic36 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : TopologyByExample.PunctiformSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact142 fact284 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic44 _ _ _ Shared03.fact123 Shared02.fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact309 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact310 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact311 : ¬(CompactSpace (sp5)) :=
  propLogic27 _ _ _ Shared02.fact53 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact312 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic27 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : SigmaCompactSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact154 Shared02.fact84 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact314 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic46 _ _ _ Shared02.fact75 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h663 : Nonempty (ℕ → Bool) := condition139
  have _h664 : Nonempty TopologyByExample.MetricFan := condition276
  propLogic259 _ _ _ _ _ Shared03.fact132 Shared02.fact47 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact318 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic148 _ _ _ _ _ _ _ Shared03.fact149 Shared02.fact68 Shared02.fact54 Shared02.fact66 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact320 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic31 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : SecondCountableTopology (sp5) :=
  propLogic44 _ _ _ Shared03.fact149 Shared02.fact68 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : T1Space (sp5) :=
  propLogic44 _ _ _ Shared03.fact160 Shared02.fact70 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h679 : (ZeroDimensionalSpace (sp5)) → (SecondCountableTopology (sp5)) → (T1Space (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp5
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp5) := h1
      let : SecondCountableTopology (sp5) := h2
      let : T1Space (sp5) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)
    have h674 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic58 (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) (T1Space (sp5)) (ZeroDimensionalSpace (sp5)) fact304 fact321 fact322 h679
    exact h674
private theorem fact324 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic44 _ _ _ Shared03.fact115 Shared02.fact71 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact117 Shared02.fact65 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact119 Shared02.fact72 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact116 Shared02.fact61 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact168 Shared02.fact88 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact100 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact153 Shared02.fact83 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ Shared02.fact55 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic216 _ _ _ _ fact331 Shared02.fact54 Shared02.fact53 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic3 _ _ Shared02.fact53 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic260 _ _ _ _ fact332 Shared02.fact54 fact333 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact335 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ Shared02.fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact337 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact339 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact340 : PreconnectedSpace Unit :=
  propLogic2 _ _ Shared03.fact279 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact341 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact342 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact343 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic2 _ _ Shared03.fact282 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact344 : TopologyByExample.HasDispersionPoint Unit :=
  have _h715 : Nonempty Unit := condition240
  propLogic2 _ _ Shared03.fact282 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact345 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic24 _ _ _ fact343 Shared03.fact295 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Unit)))
private theorem fact346 : ZeroDimensionalSpace Unit :=
  propLogic1 _ _ Shared03.fact283 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact347 : T0Space Unit :=
  propLogic1 _ _ Shared03.fact298 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
private theorem fact348 : TotallySeparatedSpace Unit :=
  propLogic5 _ _ _ fact346 fact347 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact349 : TopologyByExample.ScatteredSpace Unit :=
  propLogic1 _ _ Shared03.fact283 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact350 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact351 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic1 _ _ fact350 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact352 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h732 : (DiscreteTopology Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : DiscreteTopology Unit := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h731 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic1 (DiscreteTopology Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) Shared03.fact283 h732
    exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := by
  have h736 : Nonempty Unit := condition240
  let : Nonempty Unit := h736
  have h735 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := inferInstance
  exact h735
private theorem fact355 : ¬(PreconnectedSpace (sp6)) :=
  have _h734 : Nonempty ℝ := condition102
  have _h737 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition354
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact356 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h740 : Nonempty ℝ := condition102
  have _h741 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition354
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact357 : ¬(LocallyConnectedSpace ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogic27 _ _ _ Shared01.fact187 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact358 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic154 _ _ _ fact357 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact359 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact360 : T1Space ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact303 Shared01.fact174 («conditional_rule.sum-t1» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact361 : T1Space (sp6) :=
  propLogic153 _ _ _ Shared03.fact356 fact360 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact362 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact358 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact363 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact361 fact362 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact364 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact357 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact365 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact359 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact367 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact349 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact368 : ¬(DiscreteTopology (sp6)) :=
  propLogic152 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact369 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact346 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact370 : TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact290 Shared01.fact178 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact371 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic153 _ _ _ Shared03.fact338 fact370 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact372 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact356 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact373 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact374 : ¬(CompactSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact321 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact375 : LocallyCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact293 Shared01.fact185 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact376 : LocallyCompactSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact342 fact375 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact377 : SigmaCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact302 Shared01.fact196 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact378 : SigmaCompactSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact353 fact377 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact379 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic152 _ _ _ Shared03.fact345 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact380 : TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic46 _ _ _ Shared01.fact182 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact381 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic155 _ _ _ fact380 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact382 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h794 : Nonempty ℝ := condition102
  have _h795 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition354
  propLogic240 _ _ _ Shared03.fact344 fact357 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact383 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact384 : SecondCountableTopology ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact300 Shared01.fact193 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact385 : TopologyByExample.ScatteredSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ fact349 Shared01.fact180 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact386 : ¬(DiscreteTopology ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogic27 _ _ _ Shared01.fact169 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact387 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic148 _ _ _ _ _ _ _ Shared03.fact350 fact384 fact385 fact386 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact388 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact389 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic157 _ _ _ Shared03.fact348 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact390 : CompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact281 Shared01.fact146 («conditional_rule.sum-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact391 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h814 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := condition354
  propLogic168 _ _ _ _ _ Shared03.fact327 Shared03.fact339 fact390 Shared03.fact321 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact392 : TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact280 Shared01.fact149 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact393 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic153 _ _ _ Shared03.fact329 fact392 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact394 : TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact288 Shared01.fact166 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact395 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact332 fact394 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact396 : TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact289 Shared01.fact172 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact397 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact337 fact396 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact398 : TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact286 Shared01.fact163 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact399 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact330 fact398 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact305 Shared01.fact206 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact401 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact360 fact400 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact402 : TopologicalSpace.IsCompletelyMetrizableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact284 Shared01.fact152 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact403 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact322 fact402 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact404 : TopologicalSpace.SeparableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact301 Shared01.fact195 («conditional_rule.sum-separable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact405 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic153 _ _ _ Shared03.fact351 fact404 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition406 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := by
  have h847 : Nonempty (ℕ → Bool) := condition139
  let : Nonempty (ℕ → Bool) := h847
  have h846 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := inferInstance
  exact h846
private theorem fact407 : ¬(PreconnectedSpace (sp8)) :=
  have _h845 : Nonempty ℝ := condition102
  have _h848 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition406
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact408 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h851 : Nonempty ℝ := condition102
  have _h852 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition406
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact409 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Unit))) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact410 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic154 _ _ _ fact409 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact411 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact412 : T1Space ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact160 Shared03.fact303 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact413 : T1Space (sp8) :=
  propLogic153 _ _ _ Shared03.fact356 fact412 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact414 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact358 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact415 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic0 _ _ _ fact413 fact414 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact416 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact357 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact417 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact359 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact418 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact419 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact349 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact420 : ¬(DiscreteTopology (sp8)) :=
  propLogic152 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact421 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact346 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact422 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact123 Shared03.fact290 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact423 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic153 _ _ _ Shared03.fact338 fact422 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact424 : ¬(ContractibleSpace (sp8)) :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact425 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact426 : ¬(CompactSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact321 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact427 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact132 Shared03.fact293 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact428 : LocallyCompactSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact342 fact427 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact429 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact154 Shared03.fact302 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact430 : SigmaCompactSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact353 fact429 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact431 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact345 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact432 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic46 _ _ _ Shared03.fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact433 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic155 _ _ _ fact432 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact434 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h905 : Nonempty ℝ := condition102
  have _h906 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition406
  propLogic240 _ _ _ Shared03.fact344 fact409 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact435 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact434 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact436 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic29 _ _ _ Shared03.fact114 Shared03.fact285 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact437 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic5 _ _ _ Shared03.fact328 fact436 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact438 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact435 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact439 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic157 _ _ _ Shared03.fact348 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact440 : CompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact104 Shared03.fact281 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact441 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h921 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition406
  propLogic168 _ _ _ _ _ Shared03.fact327 Shared03.fact339 fact440 Shared03.fact321 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact442 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact115 Shared03.fact280 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact443 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic153 _ _ _ Shared03.fact329 fact442 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact444 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact117 Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact445 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact332 fact444 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact446 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact119 Shared03.fact289 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact447 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact337 fact446 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact448 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact116 Shared03.fact286 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact449 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact330 fact448 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact450 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact168 Shared03.fact305 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact451 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact360 fact450 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact452 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact100 Shared03.fact284 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact453 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact322 fact452 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact454 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared03.fact153 Shared03.fact301 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact351 fact454 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact2, fact3, fact7, fact8, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact9, fact18, fact19, fact20, fact23, fact25, fact26, fact29, fact30, fact31, fact34, fact35, fact36, fact39, fact38, fact40, fact41, fact43, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact2) (dec_false fact3) (dec_true fact7) (dec_false fact8) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact9) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_true fact43) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact50, fact51⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact53, fact54, fact55, fact56, fact59, fact62, fact64, fact66, fact73, fact75, fact76, fact78, fact58, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact91, fact95, fact94, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact58) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact91) (dec_false fact95) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_true fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact100, fact101⟩, realises64⟩
-- 0000000000000000000000100000111: sum(plane, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := ⟨fact105, fact106, fact107, fact108, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact109, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact132, fact131, fact133, fact134, fact135, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  Core.mk_realises 1883242496 (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact109) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact132) (dec_false fact131) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_true fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact137, fact138⟩, realises86⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact140, fact141, Shared00.fact454, fact142, fact143, Shared00.fact477, Shared00.fact472, Shared00.fact480, Shared00.fact497, Shared00.fact459, Shared00.fact436, Shared00.fact457, Shared00.fact444, fact144, fact145, Shared00.fact417, Shared00.fact451, Shared00.fact469, fact146, fact147, fact148, fact149, Shared00.fact425, fact150, fact151, fact152, Shared00.fact438, Shared00.fact433, Shared00.fact442, Shared00.fact431, Shared00.fact493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact140) (dec_false fact141) (dec_false Shared00.fact454) (dec_false fact142) (dec_false fact143) (dec_false Shared00.fact477) (dec_false Shared00.fact472) (dec_false Shared00.fact480) (dec_false Shared00.fact497) (dec_false Shared00.fact459) (dec_false Shared00.fact436) (dec_false Shared00.fact457) (dec_false Shared00.fact444) (dec_false fact144) (dec_false fact145) (dec_false Shared00.fact417) (dec_true Shared00.fact451) (dec_true Shared00.fact469) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true Shared00.fact425) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false Shared00.fact438) (dec_false Shared00.fact433) (dec_true Shared00.fact442) (dec_true Shared00.fact431) (dec_true Shared00.fact493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared00.fact421, Shared00.fact464⟩, realises87⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact155, fact156, fact157, fact158, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact159, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact182, fact181, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact159) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact182) (dec_false fact181) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact187, fact188⟩, realises89⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨Shared02.fact98, fact189, Shared02.fact121, fact190, fact191, Shared02.fact147, Shared02.fact145, Shared02.fact149, Shared02.fact153, Shared02.fact137, Shared02.fact107, Shared02.fact132, Shared02.fact110, fact192, fact193, Shared02.fact93, Shared02.fact118, Shared02.fact143, Shared02.fact130, Shared02.fact115, Shared02.fact116, Shared02.fact90, Shared02.fact99, Shared02.fact89, Shared02.fact134, fact194, Shared02.fact108, Shared02.fact103, Shared02.fact109, Shared02.fact102, Shared02.fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true Shared02.fact98) (dec_true fact189) (dec_true Shared02.fact121) (dec_false fact190) (dec_false fact191) (dec_false Shared02.fact147) (dec_false Shared02.fact145) (dec_false Shared02.fact149) (dec_false Shared02.fact153) (dec_false Shared02.fact137) (dec_false Shared02.fact107) (dec_false Shared02.fact132) (dec_false Shared02.fact110) (dec_true fact192) (dec_false fact193) (dec_false Shared02.fact93) (dec_true Shared02.fact118) (dec_true Shared02.fact143) (dec_false Shared02.fact130) (dec_false Shared02.fact115) (dec_true Shared02.fact116) (dec_true Shared02.fact90) (dec_true Shared02.fact99) (dec_true Shared02.fact89) (dec_false Shared02.fact134) (dec_false fact194) (dec_false Shared02.fact108) (dec_false Shared02.fact103) (dec_true Shared02.fact109) (dec_true Shared02.fact102) (dec_true Shared02.fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨Shared02.fact95, Shared02.fact140⟩, realises97⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact196, fact197, fact198, fact199, fact202, fact201, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact218, fact219, fact221, fact222, fact223, fact226, fact225, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact202) (dec_false fact201) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact226) (dec_false fact225) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact231, fact232⟩, realises113⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨Shared01.fact213, Shared01.fact212, Shared01.fact235, fact233, fact234, Shared01.fact239, Shared01.fact243, Shared01.fact244, Shared01.fact246, Shared01.fact241, Shared01.fact229, Shared01.fact240, Shared01.fact223, Shared01.fact211, Shared01.fact231, Shared01.fact209, Shared01.fact216, Shared01.fact218, Shared01.fact238, Shared01.fact234, fact236, fact237, fact220, fact239, Shared01.fact207, Shared01.fact228, Shared01.fact227, Shared01.fact224, Shared01.fact225, Shared01.fact226, Shared01.fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true Shared01.fact213) (dec_true Shared01.fact212) (dec_true Shared01.fact235) (dec_false fact233) (dec_false fact234) (dec_false Shared01.fact239) (dec_false Shared01.fact243) (dec_false Shared01.fact244) (dec_false Shared01.fact246) (dec_false Shared01.fact241) (dec_false Shared01.fact229) (dec_false Shared01.fact240) (dec_true Shared01.fact223) (dec_true Shared01.fact211) (dec_false Shared01.fact231) (dec_false Shared01.fact209) (dec_true Shared01.fact216) (dec_true Shared01.fact218) (dec_false Shared01.fact238) (dec_false Shared01.fact234) (dec_false fact236) (dec_false fact237) (dec_false fact220) (dec_false fact239) (dec_true Shared01.fact207) (dec_false Shared01.fact228) (dec_false Shared01.fact227) (dec_true Shared01.fact224) (dec_true Shared01.fact225) (dec_true Shared01.fact226) (dec_true Shared01.fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨Shared01.fact210, Shared01.fact242⟩, realises154⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact241, fact242, fact243, fact244, fact247, fact246, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact269, fact268, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact247) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact269) (dec_false fact268) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact274, fact275⟩, realises156⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact277, fact278, Shared01.fact380, fact279, fact280, Shared01.fact399, Shared01.fact397, fact283, Shared01.fact375, Shared01.fact392, Shared01.fact377, fact285, fact286, fact287, fact288, Shared01.fact352, Shared01.fact368, Shared01.fact360, Shared01.fact390, Shared01.fact379, fact290, fact291, Shared01.fact369, fact292, Shared01.fact391, fact294, fact295, Shared01.fact376, Shared01.fact378, Shared01.fact371, Shared01.fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact277) (dec_false fact278) (dec_false Shared01.fact380) (dec_false fact279) (dec_false fact280) (dec_true Shared01.fact399) (dec_true Shared01.fact397) (dec_true fact283) (dec_true Shared01.fact375) (dec_false Shared01.fact392) (dec_false Shared01.fact377) (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false Shared01.fact352) (dec_false Shared01.fact368) (dec_true Shared01.fact360) (dec_false Shared01.fact390) (dec_false Shared01.fact379) (dec_false fact290) (dec_false fact291) (dec_false Shared01.fact369) (dec_false fact292) (dec_false Shared01.fact391) (dec_true fact294) (dec_true fact295) (dec_true Shared01.fact376) (dec_true Shared01.fact378) (dec_true Shared01.fact371) (dec_true Shared01.fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared01.fact357, Shared01.fact394⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact323, fact324, fact325, fact326, fact327, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_true fact326) (dec_true fact327) (dec_true fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact329, fact330⟩, realises167⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨Shared02.fact60, Shared02.fact80, Shared02.fact78, fact334, fact332, Shared02.fact87, Shared02.fact86, fact282, Shared02.fact58, Shared02.fact54, Shared02.fact66, fact284, Shared02.fact74, fact335, Shared02.fact73, Shared02.fact53, Shared02.fact47, Shared02.fact84, Shared02.fact79, Shared02.fact75, fact336, fact337, fact338, fact339, Shared02.fact82, Shared02.fact77, Shared02.fact71, Shared02.fact65, Shared02.fact72, Shared02.fact61, Shared02.fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false Shared02.fact60) (dec_false Shared02.fact80) (dec_false Shared02.fact78) (dec_false fact334) (dec_false fact332) (dec_true Shared02.fact87) (dec_true Shared02.fact86) (dec_true fact282) (dec_true Shared02.fact58) (dec_true Shared02.fact54) (dec_false Shared02.fact66) (dec_true fact284) (dec_true Shared02.fact74) (dec_false fact335) (dec_false Shared02.fact73) (dec_false Shared02.fact53) (dec_false Shared02.fact47) (dec_true Shared02.fact84) (dec_false Shared02.fact79) (dec_true Shared02.fact75) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false Shared02.fact82) (dec_true Shared02.fact77) (dec_true Shared02.fact71) (dec_true Shared02.fact65) (dec_true Shared02.fact72) (dec_true Shared02.fact61) (dec_true Shared02.fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared02.fact56, Shared02.fact83⟩, realises168⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact340, fact342, Shared03.fact294, fact343, fact344, fact345, Shared03.fact304, fact348, fact346, fact349, Shared03.fact283, Shared03.fact299, Shared03.fact290, fact341, Shared03.fact279, Shared03.fact281, Shared03.fact293, Shared03.fact302, Shared03.fact297, Shared03.fact292, fact352, fact351, Shared03.fact285, fact350, Shared03.fact298, fact353, Shared03.fact280, Shared03.fact288, Shared03.fact289, Shared03.fact286, Shared03.fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact340) (dec_true fact342) (dec_true Shared03.fact294) (dec_true fact343) (dec_true fact344) (dec_true fact345) (dec_true Shared03.fact304) (dec_true fact348) (dec_true fact346) (dec_true fact349) (dec_true Shared03.fact283) (dec_true Shared03.fact299) (dec_true Shared03.fact290) (dec_true fact341) (dec_true Shared03.fact279) (dec_true Shared03.fact281) (dec_true Shared03.fact293) (dec_true Shared03.fact302) (dec_false Shared03.fact297) (dec_true Shared03.fact292) (dec_true fact352) (dec_true fact351) (dec_true Shared03.fact285) (dec_true fact350) (dec_true Shared03.fact298) (dec_true fact353) (dec_true Shared03.fact280) (dec_true Shared03.fact288) (dec_true Shared03.fact289) (dec_true Shared03.fact286) (dec_true Shared03.fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared03.fact284, Shared03.fact301⟩, realises190⟩
-- 0000000000001000110100000011111: sum(real-line, sum(one-point-space, one-point-compactification(discrete-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (¬(PreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), @OrderTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) := ⟨fact355, fact356, fact358, fact359, fact363, fact362, fact364, fact365, fact366, fact367, fact368, fact369, fact371, fact372, fact373, fact374, fact376, fact378, fact379, fact381, fact382, fact383, fact387, fact388, fact389, fact391, fact393, fact395, fact397, fact399, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  Core.mk_realises 2081099776 (dec_false fact355) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_false fact363) (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact376) (dec_true fact378) (dec_false fact379) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact391) (dec_true fact393) (dec_true fact395) (dec_true fact397) (dec_true fact399) (dec_true fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), inferInstance, ⟨fact403, fact405⟩, realises214⟩
-- 0000000000001000110100100011111: sum(real-line, sum(cantor-set, one-point-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) := ⟨fact407, fact408, fact410, fact411, fact415, fact414, fact416, fact417, fact418, fact419, fact420, fact421, fact423, fact424, fact425, fact426, fact428, fact430, fact431, fact433, fact434, fact435, fact437, fact438, fact439, fact441, fact443, fact445, fact447, fact449, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  Core.mk_realises 2085294080 (dec_false fact407) (dec_false fact408) (dec_false fact410) (dec_false fact411) (dec_false fact415) (dec_false fact414) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact428) (dec_true fact430) (dec_false fact431) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact441) (dec_true fact443) (dec_true fact445) (dec_true fact447) (dec_true fact449) (dec_true fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), inferInstance, ⟨fact453, fact455⟩, realises215⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
