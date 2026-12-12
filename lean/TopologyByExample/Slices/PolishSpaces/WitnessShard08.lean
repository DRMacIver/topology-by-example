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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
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
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesGlue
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp2 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev sp3 := (TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp4 := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit
private noncomputable abbrev sp5 := (ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)
private noncomputable abbrev sp6 := TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)
private noncomputable abbrev sp7 := (Bool) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp8 := (Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp9 := (ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp10 := (ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → unitInterval) := by
  have h2 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.InfiniteCage := by
  have h4 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp5)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := condition0
  have _h5 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic52 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic50 _ _ _ Shared03.fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact161 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact172 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact177 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact164 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(DiscreteTopology (sp5)) :=
  propLogic50 _ _ _ Shared03.fact138 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact162 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact19 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(CompactSpace (sp5)) :=
  propLogic52 _ _ _ fact19 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic52 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact24 : SigmaCompactSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact151 fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact152 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact26 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact28 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : T2Space TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact32 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic14 _ _ _ _ fact26 fact30 fact32 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic63 _ _ _ Shared03.fact142 fact33 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h64 : Nonempty (ℕ → unitInterval) := condition0
  have _h65 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic228 _ _ _ Shared03.fact148 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact37 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact38 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic3 _ _ _ fact28 fact37 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact39 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic4 _ _ _ fact28 fact38 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact40 : SecondCountableTopology (sp5) :=
  propLogic71 _ _ _ Shared03.fact129 fact39 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact41 : T2Space (sp5) :=
  propLogic71 _ _ _ Shared03.fact150 fact29 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact42 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic102 _ _ _ _ _ fact24 fact40 fact41 fact22 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp5)))
private theorem fact43 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact163 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact45 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic50 _ _ _ Shared03.fact139 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h88 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h85 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact40 fact45 h88
  exact h85
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact135 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact134 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact49 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact131 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact50 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact130 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact116 fact27 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact166 fact38 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty Bool := by
  have h103 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h103
  have h102 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h103
    exact (inferInstance))
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h105 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h105
private theorem fact55 : ¬(PreconnectedSpace (sp7)) :=
  have _h104 : Nonempty Bool := condition53
  have _h106 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic78 _ _ _ Shared03.fact469 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h109 : Nonempty Bool := condition53
  have _h110 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic78 _ _ _ Shared02.fact84 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact57 : LocallyConnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact99 Shared02.fact143 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic117 _ _ _ Shared03.fact320 Shared02.fact137 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact60 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h119 : Nonempty Bool := condition53
  have _h120 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic77 _ _ _ Shared02.fact151 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact61 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h123 : Nonempty Bool := condition53
  have _h124 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic77 _ _ _ Shared02.fact147 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact62 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h127 : Nonempty Bool := condition53
  have _h128 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic77 _ _ _ Shared02.fact152 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h131 : Nonempty Bool := condition53
  have _h132 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic77 _ _ _ Shared02.fact153 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact64 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h135 : Nonempty Bool := condition53
  have _h136 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic77 _ _ _ Shared02.fact149 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact65 : ¬(DiscreteTopology (sp7)) :=
  have _h139 : Nonempty Bool := condition53
  propLogic57 _ _ Shared02.fact132 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact66 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h142 : Nonempty Bool := condition53
  have _h143 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic98 _ _ _ Shared02.fact148 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact108 Shared02.fact145 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact68 : RegularSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact329 Shared02.fact129 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : T1Space (sp7) :=
  propLogic1 _ _ _ Shared03.fact453 Shared02.fact136 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h153 : Nonempty Bool := condition53
  have _h154 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic98 _ _ _ Shared02.fact131 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact71 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic101 _ _ _ _ _ fact67 fact68 fact69 fact70 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact72 : ¬(ContractibleSpace (sp7)) :=
  propLogic78 _ _ _ Shared02.fact85 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic118 _ _ _ Shared02.fact92 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : CompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact332 Shared02.fact118 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact75 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact98 Shared02.fact142 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic79 _ _ _ Shared02.fact101 Shared02.fact146 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic77 _ _ _ Shared02.fact138 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h170 : Nonempty Bool := condition53
  have _h171 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic230 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact357 Shared02.fact123 Shared02.fact139 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact80 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h176 : Nonempty Bool := condition53
  have _h177 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic231 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact357 Shared03.fact351 Shared02.fact123 Shared02.fact126 Shared02.fact139 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact81 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact82 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h182 : Nonempty Bool := condition53
  have _h183 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic118 _ _ _ Shared02.fact105 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h186 : Nonempty Bool := condition53
  have _h187 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic232 _ _ _ _ _ Shared02.fact118 Shared02.fact140 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h190 : Nonempty Bool := condition53
  have _h191 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic98 _ _ _ Shared02.fact133 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact85 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  have _h194 : Nonempty Bool := condition53
  have _h195 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic98 _ _ _ Shared02.fact130 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  have _h198 : Nonempty Bool := condition53
  have _h199 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic98 _ _ _ Shared02.fact128 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  have _h202 : Nonempty Bool := condition53
  have _h203 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic98 _ _ _ Shared02.fact127 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact309 Shared02.fact116 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact89 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact351 Shared02.fact150 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty ℕ := by
  have h211 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h211
  have h210 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h211
    exact (inferInstance))
  exact h210
private theorem fact91 : ¬(PreconnectedSpace (sp9)) :=
  have _h212 : Nonempty ℕ := condition90
  have _h213 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h216 : Nonempty ℕ := condition90
  have _h217 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact93 : LocallyConnectedSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact410 Shared02.fact143 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact94 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact95 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic52 _ _ _ Shared02.fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact96 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact95 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact97 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact151 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact147 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact152 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact149 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(DiscreteTopology (sp9)) :=
  propLogic52 _ _ _ Shared02.fact132 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact148 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact105 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact106 : ¬(CompactSpace (sp9)) :=
  propLogic50 _ _ _ Shared03.fact364 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : LocallyCompactSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact411 Shared02.fact142 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : SigmaCompactSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact430 Shared02.fact145 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact109 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic50 _ _ _ Shared03.fact417 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic197 _ _ _ Shared03.fact398 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h257 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h257
private theorem fact112 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h256 : Nonempty ℕ := condition90
  have _h258 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition111
  propLogic233 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact422 Shared02.fact123 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact114 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h263 : Nonempty ℕ := condition90
  have _h264 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition111
  propLogic234 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact426 Shared02.fact150 Shared03.fact422 Shared02.fact123 Shared02.fact125 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact115 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact113 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic65 _ _ _ Shared01.fact178 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact117 : SecondCountableTopology (sp9) :=
  propLogic71 _ _ _ Shared03.fact403 Shared02.fact126 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic52 _ _ _ Shared02.fact133 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h275 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h270 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact117 fact118 h275
  exact h270
private theorem fact120 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact131 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact121 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact130 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact128 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact123 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact127 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact124 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact378 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact125 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact426 Shared02.fact150 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact126 : ¬(PreconnectedSpace (sp8)) :=
  have _h289 : Nonempty Bool := condition53
  have _h290 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h293 : Nonempty Bool := condition53
  have _h294 : Nonempty TopologyByExample.HilbertCubeWithTail := condition54
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact128 : LocallyConnectedSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact99 Shared02.fact143 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact129 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact130 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic77 _ _ _ Shared02.fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact131 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact130 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact151 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact133 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact147 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact152 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact136 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact149 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : ¬(DiscreteTopology (sp8)) :=
  propLogic77 _ _ _ Shared02.fact132 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact138 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact148 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact140 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact141 : CompactSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact332 Shared02.fact118 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : LocallyCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact98 Shared02.fact142 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact143 : SigmaCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared02.fact108 Shared02.fact145 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic78 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact145 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic167 _ _ _ Shared02.fact95 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h333 : Nonempty Bool := condition53
  have _h334 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition111
  propLogic210 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact357 Shared02.fact123 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact148 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h339 : Nonempty Bool := condition53
  have _h340 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition111
  propLogic236 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact351 Shared02.fact150 Shared03.fact357 Shared02.fact123 Shared02.fact125 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact149 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact150 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic118 _ _ _ Shared02.fact105 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact151 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared03.fact332 Shared02.fact118 Shared02.fact140 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic77 _ _ _ Shared02.fact133 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact131 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact154 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact130 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact155 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact128 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact156 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic77 _ _ _ Shared02.fact127 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact309 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact158 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact351 Shared02.fact150 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition159 : Nonempty TopologyByExample.InfiniteBroom := by
  have h363 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty TopologyByExample.PolCompactum := by
  have h365 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h365
private theorem fact161 : ¬(PreconnectedSpace (sp3)) :=
  have _h364 : Nonempty TopologyByExample.InfiniteBroom := condition159
  have _h366 : Nonempty TopologyByExample.PolCompactum := condition160
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact162 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h369 : Nonempty TopologyByExample.InfiniteBroom := condition159
  have _h370 : Nonempty TopologyByExample.PolCompactum := condition160
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact163 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
private theorem fact164 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic78 _ _ _ fact163 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact165 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact166 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic77 _ _ _ Shared02.fact168 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact167 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact166 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact168 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
private theorem fact169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic78 _ _ _ fact168 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact170 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact171 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic78 _ _ _ fact170 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact172 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic7 _ _ fact170 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact173 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic78 _ _ _ fact172 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact174 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
private theorem fact175 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
private theorem fact176 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact177 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic17 _ _ _ fact174 fact176 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic78 _ _ _ fact177 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact179 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
private theorem fact180 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact181 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogic99 _ _ _ fact180 fact177 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact182 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic78 _ _ _ fact181 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact183 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
private theorem fact184 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact185 : ¬(DiscreteTopology (sp3)) :=
  propLogic78 _ _ _ fact184 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact186 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact187 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic78 _ _ _ fact186 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact188 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact189 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact190 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact191 : ¬(CompactSpace (sp3)) :=
  propLogic78 _ _ _ fact190 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact192 : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact193 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic78 _ _ _ fact192 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact194 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
private theorem fact195 : SigmaCompactSpace (sp3) :=
  propLogic76 _ _ _ fact194 Shared02.fact165 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact196 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact197 : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact198 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
private theorem fact199 : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h431 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact200 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic15 _ _ _ _ _ fact196 fact197 fact194 fact199 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact201 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic78 _ _ _ fact200 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact202 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic116 _ _ _ Shared02.fact169 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h438 : Nonempty TopologyByExample.InfiniteBroom := condition159
  have _h439 : Nonempty TopologyByExample.PolCompactum := condition160
  propLogic195 _ _ _ _ _ fact192 Shared02.fact170 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact205 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact206 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ _ fact180 fact205 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact207 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ _ fact180 fact206 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact208 : SecondCountableTopology (sp3) :=
  propLogic76 _ _ _ fact207 Shared02.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact209 : T2Space (sp3) :=
  propLogic76 _ _ _ fact196 Shared02.fact166 («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic102 _ _ _ _ _ fact195 fact208 fact209 fact193 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic118 _ _ _ fact212 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
private theorem fact215 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic78 _ _ _ fact214 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h462 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h459 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact208 fact215 h462
  exact h459
private theorem fact217 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic77 _ _ _ Shared02.fact164 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact218 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic77 _ _ _ Shared02.fact163 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact219 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic77 _ _ _ Shared02.fact159 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact220 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact221 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact222 : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact223 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact224 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
private theorem fact225 : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogic40 _ _ _ _ _ fact194 fact222 fact223 fact224 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact226 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact227 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic5 _ _ _ _ fact226 fact207 fact222 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact228 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic12 _ _ _ _ fact207 fact221 fact227 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic76 _ _ _ fact228 Shared02.fact171 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact230 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic76 _ _ _ fact179 Shared02.fact157 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact231 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic76 _ _ _ fact206 Shared02.fact160 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition232 : Nonempty TopologyByExample.DisjointCubes := by
  have h492 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h494 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h494
private theorem fact234 : ¬(PreconnectedSpace (sp1)) :=
  have _h493 : Nonempty TopologyByExample.DisjointCubes := condition232
  have _h495 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition233
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact235 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h498 : Nonempty TopologyByExample.DisjointCubes := condition232
  have _h499 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition233
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact236 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact237 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact238 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact239 : LocallyConnectedSpace (sp1) :=
  propLogic76 _ _ _ Shared02.fact55 fact238 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact240 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact241 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic78 _ _ _ Shared02.fact50 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact242 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact241 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact243 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact69 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact244 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact66 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact245 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact70 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact246 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact72 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact247 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact67 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact248 : ¬(DiscreteTopology (sp1)) :=
  propLogic78 _ _ _ Shared02.fact48 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact249 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact63 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact250 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact251 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact252 : ¬(CompactSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact253 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact254 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact255 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic77 _ _ _ fact254 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact256 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact257 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic77 _ _ _ fact256 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact258 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact259 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact260 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic74 _ _ fact259 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact261 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic79 _ _ _ Shared02.fact51 fact260 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h546 : Nonempty TopologyByExample.DisjointCubes := condition232
  have _h547 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition233
  propLogic135 _ _ _ _ _ Shared02.fact54 fact254 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact264 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact265 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic189 _ _ _ _ _ _ _ _ _ _ Shared02.fact68 fact265 Shared02.fact54 fact259 Shared02.fact44 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic118 _ _ _ Shared02.fact64 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact269 : SecondCountableTopology (sp1) :=
  propLogic76 _ _ _ Shared02.fact52 fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact270 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic78 _ _ _ Shared02.fact49 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h564 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h559 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact269 fact270 h564
  exact h559
private theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact47 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact273 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ Shared02.fact46 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact274 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact275 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic76 _ _ _ Shared02.fact45 fact274 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact277 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact278 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact279 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact280 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic12 _ _ _ _ fact264 fact279 fact274 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact281 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic76 _ _ _ Shared02.fact71 fact280 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact282 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic76 _ _ _ Shared02.fact38 fact276 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact283 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic76 _ _ _ Shared02.fact68 fact265 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition284 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h587 : Nonempty TopologyByExample.DisjointCubes := condition232
  let : Nonempty TopologyByExample.DisjointCubes := h587
  have h586 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h586
private theorem fact285 : ¬(PreconnectedSpace (sp0)) :=
  have _h588 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition284
  have _h589 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition233
  propLogic105 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact286 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h592 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition284
  have _h593 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition233
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact287 : LocallyConnectedSpace (sp0) :=
  propLogic76 _ _ _ Shared00.fact499 fact238 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact288 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact289 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact290 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic77 _ _ _ fact289 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact291 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact292 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact293 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic84 _ _ _ fact237 fact292 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact294 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic77 _ _ _ fact293 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact295 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact289 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact296 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic77 _ _ _ fact295 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact297 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact298 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic77 _ _ _ fact297 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact299 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact300 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact301 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact302 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact303 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact304 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic17 _ _ _ fact301 fact303 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic77 _ _ _ fact304 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact306 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic31 _ _ _ fact264 fact256 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic77 _ _ _ fact306 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact308 : ¬(DiscreteTopology (sp0)) :=
  propLogic77 _ _ _ fact292 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact309 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact310 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic77 _ _ _ fact309 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact311 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact312 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact313 : ¬(CompactSpace (sp0)) :=
  propLogic77 _ _ _ fact302 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact314 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic77 _ _ _ fact254 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact315 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic77 _ _ _ fact256 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact316 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic78 _ _ _ Shared00.fact508 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact317 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic167 _ _ _ Shared00.fact492 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact318 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h654 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition284
  have _h655 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition233
  propLogic135 _ _ _ _ _ Shared00.fact496 fact254 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact319 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact320 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic189 _ _ _ _ _ _ _ _ _ _ Shared00.fact510 fact265 Shared00.fact496 fact259 Shared00.fact482 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact321 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact322 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact323 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic98 _ _ _ fact322 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact324 : SecondCountableTopology (sp0) :=
  propLogic76 _ _ _ Shared00.fact509 fact264 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact325 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic77 _ _ _ fact325 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h670 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h665 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact324 fact326 h670
  exact h665
private theorem fact328 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic78 _ _ _ Shared00.fact488 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact329 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic78 _ _ _ Shared00.fact489 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact330 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic76 _ _ _ Shared00.fact485 fact274 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact331 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic76 _ _ _ Shared00.fact520 fact280 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact332 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic76 _ _ _ Shared00.fact477 fact276 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact333 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic76 _ _ _ Shared00.fact510 fact265 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty ℝ := by
  have h685 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition335 : Nonempty (ℝ × ℝ) := by
  have h686 : Nonempty ℝ := condition334
  let : Nonempty ℝ := h686
  have h687 : Nonempty ℝ := condition334
  let : Nonempty ℝ := h687
  have h684 : Nonempty (ℝ × ℝ) := inferInstance
  exact h684
private theorem fact336 : ¬(PreconnectedSpace (sp10)) :=
  have _h688 : Nonempty (ℝ × ℝ) := condition335
  have _h689 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact337 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h692 : Nonempty (ℝ × ℝ) := condition335
  have _h693 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact338 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic52 _ _ _ fact163 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact339 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact340 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic50 _ _ _ Shared03.fact200 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact341 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact342 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic52 _ _ _ fact168 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact343 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic52 _ _ _ fact170 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact344 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic52 _ _ _ fact172 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic52 _ _ _ fact177 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact346 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic52 _ _ _ fact181 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact347 : ¬(DiscreteTopology (sp10)) :=
  propLogic52 _ _ _ fact184 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact348 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic52 _ _ _ fact186 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact349 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact350 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact336 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact351 : ¬(CompactSpace (sp10)) :=
  propLogic52 _ _ _ fact190 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact352 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic52 _ _ _ fact192 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact353 : SigmaCompactSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact226 fact194 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic52 _ _ _ fact200 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact355 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogic14 _ _ _ _ fact174 fact223 fact199 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact356 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic63 _ _ _ Shared03.fact205 fact355 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact357 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h734 : Nonempty (ℝ × ℝ) := condition335
  have _h735 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic228 _ _ _ Shared03.fact210 fact163 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact358 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact359 : SecondCountableTopology (sp10) :=
  propLogic71 _ _ _ Shared03.fact221 fact207 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact360 : T2Space (ℝ × ℝ) :=
  propLogic110 _ _ Shared03.fact256 Shared03.fact256 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact361 : T2Space (sp10) :=
  propLogic71 _ _ _ fact360 fact196 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact362 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic102 _ _ _ _ _ fact353 fact359 fact361 fact352 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp10)))
private theorem fact363 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact364 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic94 _ _ _ fact212 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact365 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic52 _ _ _ fact214 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h754 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h751 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact359 fact365 h754
  exact h751
private theorem fact367 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic50 _ _ _ Shared03.fact191 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact368 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact199 fact226 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact369 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact190 fact227 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact370 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact233 fact228 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact371 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact182 fact179 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact372 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact223 fact206 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact373 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact374 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact373 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact375 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact376 : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact377 : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact378 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact379 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem fact380 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact381 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem fact382 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact381 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic84 _ _ _ fact376 fact382 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact384 : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact385 : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact384 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact386 : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact387 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact388 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem fact389 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogic10 _ _ _ fact387 fact388 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact390 : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact379 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact391 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic9 _ _ _ fact386 fact390 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact392 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem fact393 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact394 : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact395 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic193 _ _ _ _ fact392 fact394 fact384 (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact396 : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact397 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact373 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact398 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem fact399 : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact400 : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ _ fact387 fact399 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact401 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ _ fact393 fact399 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact402 : BaireSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact403 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition404 : Nonempty TopologyByExample.HyperbolicRegion := by
  have h809 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  exact h809
private theorem fact405 : ¬(Subsingleton TopologyByExample.HyperbolicRegion) :=
  have _h810 : Nonempty TopologyByExample.HyperbolicRegion := condition404
  propLogic7 _ _ fact403 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact406 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  propLogic15 _ _ _ _ _ fact394 fact402 fact400 fact405 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact407 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem fact408 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem fact411 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h818 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * -
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h817 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) fact386 fact411 h818
  exact h817
private theorem fact413 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact414 : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact415 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic5 _ _ _ _ fact413 fact386 fact414 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact416 : PerfectlyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact417 : CompletelyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact418 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic12 _ _ _ _ fact386 fact417 fact415 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact419 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition420 : Nonempty (ℕ → Bool) := by
  have h833 : Nonempty (ℕ → Bool) := inferInstance
  exact h833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty TopologyByExample.CombSpace := by
  have h835 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h834 : Nonempty (ℕ → Bool) := condition420
  let : Nonempty (ℕ → Bool) := h834
  have h836 : Nonempty TopologyByExample.CombSpace := condition421
  let : Nonempty TopologyByExample.CombSpace := h836
  have h832 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h832
private theorem fact423 : ¬(PreconnectedSpace (sp2)) :=
  have _h837 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition422
  have _h838 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic105 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact424 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h841 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition422
  have _h842 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact425 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic77 _ _ _ fact163 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact426 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact427 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic78 _ _ _ Shared00.fact273 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact428 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact427 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact429 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic77 _ _ _ fact168 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact430 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic77 _ _ _ fact170 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact431 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic77 _ _ _ fact172 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic77 _ _ _ fact177 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact433 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic77 _ _ _ fact181 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact434 : ¬(DiscreteTopology (sp2)) :=
  propLogic77 _ _ _ fact184 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact435 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic77 _ _ _ fact186 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact436 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact437 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact423 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact438 : ¬(CompactSpace (sp2)) :=
  propLogic77 _ _ _ fact190 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact439 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic77 _ _ _ fact192 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact440 : SigmaCompactSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact287 fact194 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact441 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic77 _ _ _ fact200 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact442 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic79 _ _ _ Shared00.fact274 fact355 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact443 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h881 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition422
  have _h882 : Nonempty TopologyByExample.InfiniteBroom := condition159
  propLogic135 _ _ _ _ _ Shared00.fact280 fact192 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact444 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact443 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact445 : SecondCountableTopology (sp2) :=
  propLogic76 _ _ _ Shared00.fact281 fact207 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact446 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic18 _ _ _ Shared03.fact339 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact447 : T2Space (sp2) :=
  propLogic76 _ _ _ fact446 fact196 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact448 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic102 _ _ _ _ _ fact440 fact445 fact447 fact439 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact449 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact450 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic98 _ _ _ fact212 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact451 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic77 _ _ _ fact214 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h901 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h898 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact445 fact451 h901
  exact h898
private theorem fact453 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact254 fact225 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact454 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact255 fact226 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact455 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact251 fact227 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact456 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact288 fact228 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact457 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact223 fact179 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact458 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic76 _ _ _ Shared00.fact285 fact206 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic69 _ _ _ fact196 fact168 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact460 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogic7 _ _ fact459 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact461 : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact462 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem fact463 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact462 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact464 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic102 _ _ _ _ _ fact194 fact207 fact196 fact192 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact465 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact463 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h927 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h926 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogic99 (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) fact174 fact163 h927
  exact h926
private theorem fact467 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared02.fact180 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact468 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic37 _ _ _ _ fact467 Shared02.fact179 Shared02.fact173 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact469 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic7 _ _ Shared02.fact173 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact470 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic240 _ _ _ _ fact468 Shared02.fact179 fact469 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact471 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ Shared00.fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact472 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact473 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact472 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact474 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact475 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition476 : Nonempty TopologyByExample.PolishInterlace.Space := by
  have h943 : Nonempty TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.nonempty
  exact h943
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition477 : Nonempty (ℕ → ℕ) := by
  have h945 : Nonempty (ℕ → ℕ) := inferInstance
  exact h945
private theorem fact478 : ¬(PreconnectedSpace (sp6)) :=
  have _h944 : Nonempty TopologyByExample.PolishInterlace.Space := condition476
  have _h946 : Nonempty (ℕ → ℕ) := condition477
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact479 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h949 : Nonempty TopologyByExample.PolishInterlace.Space := condition476
  have _h950 : Nonempty (ℕ → ℕ) := condition477
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact480 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic241 _ _ _ Shared01.fact49 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact481 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact482 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.completelyMetrizable
private theorem fact483 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact484 : T2Space TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact485 : T1Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact484 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact486 : T1Space (sp6) :=
  propLogic242 _ _ _ fact485 Shared01.fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact487 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.embeddableInRealLine
private theorem fact488 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_totallyDisconnected
private theorem fact489 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic17 _ _ _ fact487 fact488 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact490 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic171 _ _ _ fact489 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact491 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic31 _ _ _ fact486 fact490 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact492 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic171 _ _ _ fact488 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact493 : ¬(TotallySeparatedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic7 _ _ fact488 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact494 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic171 _ _ _ fact493 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact495 : T0Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact496 : ¬(ZeroDimensionalSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic16 _ _ _ fact495 fact493 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact497 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic171 _ _ _ fact496 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact498 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic241 _ _ _ Shared01.fact53 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact499 : ¬(DiscreteTopology (sp6)) :=
  propLogic241 _ _ _ Shared01.fact31 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact500 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic6 _ _ fact489 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact501 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic171 _ _ _ fact500 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact502 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact503 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic242 _ _ _ fact502 Shared01.fact44 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact504 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact479 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact505 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact478 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact506 : ¬(CompactSpace (sp6)) :=
  propLogic241 _ _ _ Shared01.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact507 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic241 _ _ _ Shared01.fact48 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact508 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic241 _ _ _ Shared01.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact509 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
private theorem fact510 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic171 _ _ _ fact509 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact511 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_hasIsolatedPoint
private theorem fact512 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic174 _ _ _ fact511 Shared01.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact513 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1009 : Nonempty TopologyByExample.PolishInterlace.Space := condition476
  have _h1010 : Nonempty (ℕ → ℕ) := condition477
  propLogic187 _ _ _ _ _ fact488 Shared01.fact43 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact514 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact513 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact515 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic242 _ _ _ fact482 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact516 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic242 _ _ _ fact487 Shared01.fact35 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact517 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_baire
private theorem fact518 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic243 _ _ _ _ _ fact515 fact516 fact507 fact517 (fun _ _ _ h4 ↦ «conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := (sp6)) (h4 := h4))
private theorem fact519 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact520 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic244 _ _ _ Shared01.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact521 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact487 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact522 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic242 _ _ _ fact521 Shared01.fact30 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact523 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact524 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic242 _ _ _ fact523 Shared01.fact36 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact525 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact487 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact526 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic242 _ _ _ fact525 Shared01.fact25 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact527 : SecondCountableTopology TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact528 : PerfectlyNormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact529 : CompletelyNormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact528 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact530 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic12 _ _ _ _ fact527 fact529 fact525 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact531 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic242 _ _ _ fact530 Shared01.fact59 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact532 : TopologicalSpace.SeparableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact533 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic242 _ _ _ fact532 Shared01.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition534 : Nonempty (sp6) := by
  have h1052 : Nonempty TopologyByExample.PolishInterlace.Space := condition476
  let : Nonempty TopologyByExample.PolishInterlace.Space := h1052
  have h1051 : Nonempty (sp6) := inferInstance
  exact h1051
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition535 : Nonempty Unit := by
  have h1054 : Nonempty Unit := inferInstance
  exact h1054
private theorem fact536 : ¬(PreconnectedSpace (sp4)) :=
  have _h1053 : Nonempty (sp6) := condition534
  have _h1055 : Nonempty Unit := condition535
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (Unit)))
private theorem fact537 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1058 : Nonempty (sp6) := condition534
  have _h1059 : Nonempty Unit := condition535
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (Unit)))
private theorem fact538 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic78 _ _ _ fact480 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (Unit)))
private theorem fact539 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact536 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact540 : T1Space (sp4) :=
  propLogic76 _ _ _ fact486 Shared01.fact208 («conditional_rule.sum-t1» (X := (sp6)) (Y := (Unit)))
private theorem fact541 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic78 _ _ _ fact490 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (Unit)))
private theorem fact542 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic31 _ _ _ fact540 fact541 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact543 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic78 _ _ _ fact492 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (Unit)))
private theorem fact544 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic78 _ _ _ fact494 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (Unit)))
private theorem fact545 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic78 _ _ _ fact497 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact546 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic78 _ _ _ fact498 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (Unit)))
private theorem fact547 : ¬(DiscreteTopology (sp4)) :=
  propLogic78 _ _ _ fact499 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (Unit)))
private theorem fact548 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic78 _ _ _ fact501 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (Unit)))
private theorem fact549 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic76 _ _ _ fact503 Shared01.fact196 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (Unit)))
private theorem fact550 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact537 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact551 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact536 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact552 : ¬(CompactSpace (sp4)) :=
  propLogic78 _ _ _ fact506 («conditional_rule.sum-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact553 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic78 _ _ _ fact507 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact554 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic78 _ _ _ fact508 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact555 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic78 _ _ _ fact510 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact556 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic116 _ _ _ Shared01.fact198 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (Unit)))
private theorem fact557 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1100 : Nonempty (sp6) := condition534
  have _h1101 : Nonempty Unit := condition535
  propLogic147 _ _ _ fact480 Shared01.fact200 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp6)) (Y := (Unit)))
private theorem fact558 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact557 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact559 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic192 _ _ _ _ _ _ _ _ _ _ fact533 Shared01.fact205 fact512 Shared01.fact186 fact518 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp6)) (Y := (Unit)))
private theorem fact560 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact558 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact561 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ fact520 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (Unit)))
private theorem fact562 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_point
private theorem fact563 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic76 _ _ _ fact516 Shared01.fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (Unit)))
private theorem fact564 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic76 _ _ _ fact522 Shared01.fact194 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (Unit)))
private theorem fact565 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic76 _ _ _ fact524 Shared01.fact195 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact566 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic76 _ _ _ fact526 Shared01.fact192 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact567 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic76 _ _ _ fact531 Shared01.fact210 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact568 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic76 _ _ _ fact515 Shared01.fact187 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (Unit)))
private theorem fact569 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic76 _ _ _ fact533 Shared01.fact205 («conditional_rule.sum-separable» (X := (sp6)) (Y := (Unit)))
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact2, fact3, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact20, fact22, fact24, fact25, fact34, fact35, fact36, fact42, fact43, fact44, fact46, fact45, fact47, fact48, fact49, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact51, fact52⟩, realises9⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact71, fact72, fact73, fact74, fact75, fact67, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact70, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_true fact67) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact70) (dec_false fact85) (dec_false fact86) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact88, fact89⟩, realises19⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact91, fact92, fact93, fact94, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact95, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact112, fact113, fact114, fact115, fact116, fact119, fact118, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact95) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_false fact109) (dec_true fact110) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_false fact118) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact124, fact125⟩, realises32⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact126, fact127, fact128, fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact130, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact130) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact157, fact158⟩, realises34⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact161, fact162, fact164, fact165, fact167, fact169, fact171, fact173, fact178, fact182, fact185, fact187, fact166, fact188, fact189, fact191, fact193, fact195, fact201, fact202, fact203, fact204, fact210, fact211, fact213, fact216, fact215, fact217, fact218, fact219, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact161) (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact178) (dec_false fact182) (dec_false fact185) (dec_false fact187) (dec_false fact166) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_true fact195) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact210) (dec_false fact211) (dec_false fact213) (dec_false fact216) (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact230, fact231⟩, realises54⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact234, fact235, fact239, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact241, fact250, fact251, fact252, fact255, fact257, fact258, fact261, fact262, fact263, fact266, fact267, fact268, fact271, fact270, fact272, fact273, fact275, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact234) (dec_false fact235) (dec_true fact239) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact241) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact255) (dec_false fact257) (dec_false fact258) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact271) (dec_false fact270) (dec_false fact272) (dec_false fact273) (dec_true fact275) (dec_true fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact282, fact283⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact285, fact286, fact287, fact288, fact291, fact294, fact296, fact298, fact305, fact307, fact308, fact310, fact290, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact323, fact327, fact326, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact291) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_false fact305) (dec_false fact307) (dec_false fact308) (dec_false fact310) (dec_false fact290) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact323) (dec_false fact327) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact332, fact333⟩, realises64⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact336, fact337, fact338, fact339, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact340, fact349, fact350, fact351, fact352, fact353, fact354, fact356, fact357, fact358, fact362, fact363, fact364, fact366, fact365, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact340) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact366) (dec_false fact365) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact371, fact372⟩, realises71⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨fact373, fact374, fact377, fact378, fact380, fact383, fact384, fact385, fact389, fact391, fact382, fact395, fact379, fact396, fact397, fact398, fact392, fact400, fact406, fact403, fact407, fact408, fact381, fact409, fact410, fact412, fact411, fact388, fact413, fact415, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false fact373) (dec_false fact374) (dec_true fact377) (dec_false fact378) (dec_false fact380) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact389) (dec_false fact391) (dec_false fact382) (dec_false fact395) (dec_false fact379) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact392) (dec_true fact400) (dec_false fact406) (dec_false fact403) (dec_false fact407) (dec_false fact408) (dec_false fact381) (dec_false fact409) (dec_false fact410) (dec_false fact412) (dec_false fact411) (dec_false fact388) (dec_true fact413) (dec_true fact415) (dec_true fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨fact401, fact419⟩, realises75⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact423, fact424, fact425, fact426, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact427, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact448, fact449, fact450, fact452, fact451, fact453, fact454, fact455, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact427) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact452) (dec_false fact451) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact457, fact458⟩, realises106⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨fact174, fact175, fact163, fact459, fact460, fact168, fact170, fact172, fact177, fact181, fact184, fact186, fact224, fact461, fact198, fact190, fact192, fact194, fact200, fact355, fact462, fact463, fact464, fact465, fact212, fact466, fact214, fact225, fact226, fact227, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true fact174) (dec_false fact175) (dec_false fact163) (dec_false fact459) (dec_false fact460) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact177) (dec_false fact181) (dec_false fact184) (dec_false fact186) (dec_true fact224) (dec_false fact461) (dec_false fact198) (dec_false fact190) (dec_false fact192) (dec_true fact194) (dec_false fact200) (dec_false fact355) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact212) (dec_false fact466) (dec_false fact214) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨fact179, fact206⟩, realises109⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨Shared00.fact94, Shared00.fact112, Shared00.fact110, fact470, fact468, Shared02.fact237, Shared02.fact234, Shared00.fact122, Shared02.fact203, Shared02.fact179, Shared00.fact99, Shared00.fact114, Shared00.fact107, fact471, Shared00.fact106, Shared02.fact173, Shared02.fact198, Shared02.fact189, Shared02.fact223, Shared00.fact108, fact472, fact473, fact474, fact475, Shared00.fact116, Shared00.fact109, Shared00.fact104, Shared00.fact98, Shared00.fact105, Shared02.fact204, Shared00.fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false Shared00.fact94) (dec_false Shared00.fact112) (dec_false Shared00.fact110) (dec_false fact470) (dec_false fact468) (dec_true Shared02.fact237) (dec_true Shared02.fact234) (dec_true Shared00.fact122) (dec_true Shared02.fact203) (dec_true Shared02.fact179) (dec_false Shared00.fact99) (dec_true Shared00.fact114) (dec_true Shared00.fact107) (dec_false fact471) (dec_false Shared00.fact106) (dec_false Shared02.fact173) (dec_false Shared02.fact198) (dec_true Shared02.fact189) (dec_false Shared02.fact223) (dec_true Shared00.fact108) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false Shared00.fact116) (dec_true Shared00.fact109) (dec_true Shared00.fact104) (dec_true Shared00.fact98) (dec_true Shared00.fact105) (dec_true Shared02.fact204) (dec_true Shared00.fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared02.fact181, Shared02.fact230⟩, realises168⟩
-- 0000000000001000000000000011111: interlaced-intervals-plus-baire
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (¬(PreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) := ⟨fact478, fact479, fact480, fact481, fact491, fact490, fact492, fact494, fact497, fact498, fact499, fact501, fact503, fact504, fact505, fact506, fact507, fact508, fact510, fact512, fact513, fact514, fact518, fact519, fact520, fact517, fact516, fact522, fact524, fact526, fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  Core.mk_realises 2080378880 (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact491) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact501) (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact510) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact517) (dec_true fact516) (dec_true fact522) (dec_true fact524) (dec_true fact526) (dec_true fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), inferInstance, ⟨fact515, fact533⟩, realises228⟩
-- 0000000000001000000100000011111: interlaced-intervals-plus-baire-and-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(PreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(DiscreteTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(ContractibleSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(CompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) := ⟨fact536, fact537, fact538, fact539, fact542, fact541, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  Core.mk_realises 2080903168 (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact542) (dec_false fact541) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_true fact564) (dec_true fact565) (dec_true fact566) (dec_true fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), inferInstance, ⟨fact568, fact569⟩, realises229⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
