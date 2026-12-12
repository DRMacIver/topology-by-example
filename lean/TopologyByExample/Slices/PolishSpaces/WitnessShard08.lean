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
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic47 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic46 _ _ _ Shared00.fact135 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact156 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact167 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact169 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact172 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact159 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(DiscreteTopology (sp5)) :=
  propLogic46 _ _ _ Shared00.fact133 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact157 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact19 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(CompactSpace (sp5)) :=
  propLogic47 _ _ _ fact19 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic47 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact24 : SigmaCompactSpace (sp5) :=
  propLogic68 _ _ _ Shared00.fact146 fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact147 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact26 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact28 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : T2Space TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact32 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic61 _ _ _ _ fact26 fact30 fact32 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic52 _ _ _ Shared00.fact137 fact33 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h64 : Nonempty (ℕ → unitInterval) := condition0
  have _h65 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic232 _ _ _ Shared00.fact143 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact37 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact38 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic20 _ _ _ fact28 fact37 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact39 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic21 _ _ _ fact28 fact38 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact40 : SecondCountableTopology (sp5) :=
  propLogic68 _ _ _ Shared00.fact124 fact39 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact41 : BaireSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteCage)))
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteCage) :=
  propLogic243 _ _ _ _ _ fact23 fact29 fact41 fact21 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.InfiniteCage) :=
  propLogic34 _ _ _ fact26 fact42 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.InfiniteCage)))
private theorem fact44 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic47 _ _ _ fact43 («conditional_rule.sum-open-orbits» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact45 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic54 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic48 _ _ _ Shared00.fact158 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic46 _ _ _ Shared00.fact134 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h94 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h91 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact40 fact48 h94
  exact h91
private theorem fact50 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact130 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact129 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact52 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact126 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact53 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic46 _ _ _ Shared00.fact125 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic68 _ _ _ Shared00.fact111 fact27 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact55 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic68 _ _ _ Shared00.fact161 fact38 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty Bool := by
  have h109 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h109
  have h108 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h109
    exact (inferInstance))
  exact h108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h111 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h111
private theorem fact58 : ¬(PreconnectedSpace (sp7)) :=
  have _h110 : Nonempty Bool := condition56
  have _h112 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic59 _ _ _ Shared03.fact316 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h115 : Nonempty Bool := condition56
  have _h116 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic59 _ _ _ Shared02.fact41 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact60 : LocallyConnectedSpace (sp7) :=
  propLogic9 _ _ _ Shared02.fact56 Shared01.fact212 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact61 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic119 _ _ _ Shared03.fact299 Shared01.fact206 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact62 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact63 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h125 : Nonempty Bool := condition56
  have _h126 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic58 _ _ _ Shared01.fact220 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact64 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h129 : Nonempty Bool := condition56
  have _h130 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic58 _ _ _ Shared01.fact216 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact65 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h133 : Nonempty Bool := condition56
  have _h134 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic58 _ _ _ Shared01.fact221 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h137 : Nonempty Bool := condition56
  have _h138 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic58 _ _ _ Shared01.fact222 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h141 : Nonempty Bool := condition56
  have _h142 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic58 _ _ _ Shared01.fact218 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact68 : ¬(DiscreteTopology (sp7)) :=
  have _h145 : Nonempty Bool := condition56
  propLogic49 _ _ Shared01.fact201 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h148 : Nonempty Bool := condition56
  have _h149 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic67 _ _ _ Shared01.fact217 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : SigmaCompactSpace (sp7) :=
  propLogic9 _ _ _ Shared03.fact323 Shared01.fact214 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact71 : RegularSpace (sp7) :=
  propLogic9 _ _ _ Shared03.fact309 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact72 : T1Space (sp7) :=
  propLogic9 _ _ _ Shared03.fact293 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h159 : Nonempty Bool := condition56
  have _h160 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic67 _ _ _ Shared01.fact200 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic114 _ _ _ _ _ fact70 fact71 fact72 fact73 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact75 : ¬(ContractibleSpace (sp7)) :=
  propLogic59 _ _ _ Shared02.fact42 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic120 _ _ _ Shared02.fact49 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : CompactSpace (sp7) :=
  propLogic9 _ _ _ Shared03.fact279 Shared01.fact187 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : LocallyCompactSpace (sp7) :=
  propLogic9 _ _ _ Shared03.fact314 Shared01.fact211 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact79 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic63 _ _ _ Shared02.fact58 Shared01.fact215 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact80 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic58 _ _ _ Shared01.fact207 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact81 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h176 : Nonempty Bool := condition56
  have _h177 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic234 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact59 Shared01.fact192 Shared01.fact208 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h182 : Nonempty Bool := condition56
  have _h183 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic235 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact59 Shared03.fact319 Shared01.fact192 Shared01.fact195 Shared01.fact208 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h188 : Nonempty Bool := condition56
  have _h189 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic120 _ _ _ Shared02.fact62 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h192 : Nonempty Bool := condition56
  have _h193 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic236 _ _ _ _ _ Shared01.fact187 Shared01.fact209 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h196 : Nonempty Bool := condition56
  have _h197 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic67 _ _ _ Shared01.fact202 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  have _h200 : Nonempty Bool := condition56
  have _h201 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic67 _ _ _ Shared01.fact199 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact89 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  have _h204 : Nonempty Bool := condition56
  have _h205 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic67 _ _ _ Shared01.fact197 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact90 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  have _h208 : Nonempty Bool := condition56
  have _h209 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic67 _ _ _ Shared01.fact196 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact91 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic9 _ _ _ Shared03.fact283 Shared01.fact185 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic9 _ _ _ Shared03.fact319 Shared01.fact219 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty ℕ := by
  have h217 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h217
  have h216 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h217
    exact (inferInstance))
  exact h216
private theorem fact94 : ¬(PreconnectedSpace (sp9)) :=
  have _h218 : Nonempty ℕ := condition93
  have _h219 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact95 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h222 : Nonempty ℕ := condition93
  have _h223 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact96 : LocallyConnectedSpace (sp9) :=
  propLogic68 _ _ _ Shared03.fact374 Shared01.fact212 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact97 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact98 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic47 _ _ _ Shared01.fact203 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact100 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact220 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact216 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact221 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact222 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact218 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact105 : ¬(DiscreteTopology (sp9)) :=
  propLogic47 _ _ _ Shared01.fact201 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact217 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact108 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact94 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact109 : ¬(CompactSpace (sp9)) :=
  propLogic46 _ _ _ Shared03.fact327 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : LocallyCompactSpace (sp9) :=
  propLogic68 _ _ _ Shared03.fact375 Shared01.fact211 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : SigmaCompactSpace (sp9) :=
  propLogic68 _ _ _ Shared03.fact397 Shared01.fact214 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic46 _ _ _ Shared03.fact384 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic200 _ _ _ Shared03.fact361 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition114 : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h263 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h263
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h262 : Nonempty ℕ := condition93
  have _h264 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition114
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact389 Shared01.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact117 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h269 : Nonempty ℕ := condition93
  have _h270 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition114
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact393 Shared01.fact219 Shared03.fact389 Shared01.fact192 Shared01.fact194 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact119 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : SecondCountableTopology (sp9) :=
  propLogic68 _ _ _ Shared03.fact366 Shared01.fact195 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact121 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic47 _ _ _ Shared01.fact202 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h281 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h276 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact120 fact121 h281
  exact h276
private theorem fact123 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact200 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact124 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact199 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact125 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact197 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact126 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic47 _ _ _ Shared01.fact196 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic68 _ _ _ Shared03.fact341 Shared01.fact185 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic68 _ _ _ Shared03.fact393 Shared01.fact219 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact129 : ¬(PreconnectedSpace (sp8)) :=
  have _h295 : Nonempty Bool := condition56
  have _h296 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact130 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h299 : Nonempty Bool := condition56
  have _h300 : Nonempty TopologyByExample.HilbertCubeWithTail := condition57
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact131 : LocallyConnectedSpace (sp8) :=
  propLogic57 _ _ _ Shared02.fact56 Shared01.fact212 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact133 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic58 _ _ _ Shared01.fact203 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact220 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact136 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact216 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact221 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact222 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact218 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact140 : ¬(DiscreteTopology (sp8)) :=
  propLogic58 _ _ _ Shared01.fact201 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact141 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact217 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact144 : CompactSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact279 Shared01.fact187 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact145 : LocallyCompactSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact314 Shared01.fact211 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : SigmaCompactSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact323 Shared01.fact214 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic59 _ _ _ Shared02.fact58 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact148 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic168 _ _ _ Shared03.fact307 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h339 : Nonempty Bool := condition56
  have _h340 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition114
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact59 Shared01.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact151 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h345 : Nonempty Bool := condition56
  have _h346 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition114
  propLogic240 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact319 Shared01.fact219 Shared02.fact59 Shared01.fact192 Shared01.fact194 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact153 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic120 _ _ _ Shared02.fact62 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact154 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic129 _ _ _ _ _ Shared03.fact279 Shared01.fact187 Shared01.fact209 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact155 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic58 _ _ _ Shared01.fact202 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact156 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact200 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact199 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact158 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact197 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact159 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic58 _ _ _ Shared01.fact196 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact160 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact283 Shared01.fact185 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact161 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact319 Shared01.fact219 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty TopologyByExample.InfiniteBroom := by
  have h369 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition163 : Nonempty TopologyByExample.PolCompactum := by
  have h371 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h371
private theorem fact164 : ¬(PreconnectedSpace (sp3)) :=
  have _h370 : Nonempty TopologyByExample.InfiniteBroom := condition162
  have _h372 : Nonempty TopologyByExample.PolCompactum := condition163
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact165 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h375 : Nonempty TopologyByExample.InfiniteBroom := condition162
  have _h376 : Nonempty TopologyByExample.PolCompactum := condition163
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact166 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
private theorem fact167 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic59 _ _ _ fact166 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact168 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact169 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic58 _ _ _ Shared03.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact170 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact171 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
private theorem fact172 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic59 _ _ _ fact171 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact173 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact174 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic59 _ _ _ fact173 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact175 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact176 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic59 _ _ _ fact175 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact177 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
private theorem fact178 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
private theorem fact179 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact180 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic44 _ _ _ fact177 fact179 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic59 _ _ _ fact180 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
private theorem fact183 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogic83 _ _ _ fact183 fact180 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact185 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic59 _ _ _ fact184 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact186 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
private theorem fact187 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact188 : ¬(DiscreteTopology (sp3)) :=
  propLogic59 _ _ _ fact187 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact189 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact190 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic59 _ _ _ fact189 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact191 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact192 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact193 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact194 : ¬(CompactSpace (sp3)) :=
  propLogic59 _ _ _ fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact195 : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact196 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic59 _ _ _ fact195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact197 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
private theorem fact198 : SigmaCompactSpace (sp3) :=
  propLogic57 _ _ _ fact197 Shared03.fact220 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact199 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact200 : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact201 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
private theorem fact202 : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h437 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic5 _ _ fact201 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact203 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic64 _ _ _ _ _ fact199 fact200 fact197 fact202 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic59 _ _ _ fact203 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact205 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic117 _ _ _ Shared03.fact224 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact206 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ _ _ fact187 Shared03.fact224 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact207 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact208 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact209 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic20 _ _ _ fact183 fact208 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact210 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic21 _ _ _ fact183 fact209 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact211 : SecondCountableTopology (sp3) :=
  propLogic57 _ _ _ fact210 Shared03.fact216 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem fact213 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.InfiniteBroom) :=
  propLogic34 _ _ _ fact177 fact212 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact214 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic59 _ _ _ fact213 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact215 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic54 _ _ _ fact211 fact214 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
private theorem fact218 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic120 _ _ _ fact217 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact219 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic59 _ _ _ fact219 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h468 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h465 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact211 fact220 h468
  exact h465
private theorem fact222 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact219 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact223 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact218 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact224 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact214 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact225 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact226 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact227 : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact228 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact229 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
private theorem fact230 : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogic41 _ _ _ _ _ fact197 fact227 fact228 fact229 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact231 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact232 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic22 _ _ _ _ fact231 fact210 fact227 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact233 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic19 _ _ _ _ fact210 fact226 fact232 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact234 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic57 _ _ _ fact233 Shared03.fact225 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic57 _ _ _ fact182 Shared03.fact212 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact236 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic57 _ _ _ fact209 Shared03.fact215 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nonempty TopologyByExample.DisjointCubes := by
  have h498 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition238 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h500 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h500
private theorem fact239 : ¬(PreconnectedSpace (sp1)) :=
  have _h499 : Nonempty TopologyByExample.DisjointCubes := condition237
  have _h501 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition238
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact240 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h504 : Nonempty TopologyByExample.DisjointCubes := condition237
  have _h505 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition238
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact241 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact242 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact243 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact244 : LocallyConnectedSpace (sp1) :=
  propLogic57 _ _ _ Shared01.fact133 fact243 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact245 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact246 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic59 _ _ _ Shared01.fact128 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact246 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact147 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact144 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact148 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact150 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact145 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact253 : ¬(DiscreteTopology (sp1)) :=
  propLogic59 _ _ _ Shared01.fact126 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact254 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact141 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact255 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact256 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact257 : ¬(CompactSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact118 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact258 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact259 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact260 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic58 _ _ _ fact259 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact261 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact262 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic58 _ _ _ fact261 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact140 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact264 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact265 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic15 _ _ fact264 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact266 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic63 _ _ _ Shared01.fact129 fact265 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact267 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h552 : Nonempty TopologyByExample.DisjointCubes := condition237
  have _h553 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition238
  propLogic137 _ _ _ Shared01.fact132 fact264 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact268 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact269 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact270 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact271 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic192 _ _ _ _ _ _ _ _ _ _ Shared01.fact146 fact270 Shared01.fact132 fact264 Shared01.fact122 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact272 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact273 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic120 _ _ _ Shared01.fact142 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact274 : SecondCountableTopology (sp1) :=
  propLogic57 _ _ _ Shared01.fact130 fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic59 _ _ _ Shared01.fact127 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h570 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h565 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact274 fact275 h570
  exact h565
private theorem fact277 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact125 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact278 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic59 _ _ _ Shared01.fact124 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact280 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic57 _ _ _ Shared01.fact123 fact279 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact282 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact283 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact284 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact285 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic19 _ _ _ _ fact269 fact284 fact279 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact286 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic57 _ _ _ Shared01.fact149 fact285 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic57 _ _ _ Shared01.fact116 fact281 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact288 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic57 _ _ _ Shared01.fact146 fact270 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h593 : Nonempty TopologyByExample.DisjointCubes := condition237
  let : Nonempty TopologyByExample.DisjointCubes := h593
  have h592 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h592
private theorem fact290 : ¬(PreconnectedSpace (sp0)) :=
  have _h594 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition289
  have _h595 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition238
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact291 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h598 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition289
  have _h599 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition238
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact292 : LocallyConnectedSpace (sp0) :=
  propLogic57 _ _ _ Shared00.fact548 fact243 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact293 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact294 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact295 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic58 _ _ _ fact294 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact295 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact297 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact298 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic12 _ _ _ fact242 fact297 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic58 _ _ _ fact298 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact300 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact301 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic58 _ _ _ fact300 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact302 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact303 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic58 _ _ _ fact302 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact304 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact305 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact306 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact307 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact261 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact308 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact307 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact309 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic44 _ _ _ fact306 fact308 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact310 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic58 _ _ _ fact309 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ _ fact269 fact261 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic58 _ _ _ fact311 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact313 : ¬(DiscreteTopology (sp0)) :=
  propLogic58 _ _ _ fact297 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact314 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact315 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic58 _ _ _ fact314 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact316 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact317 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact318 : ¬(CompactSpace (sp0)) :=
  propLogic58 _ _ _ fact307 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact319 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic58 _ _ _ fact259 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact320 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic58 _ _ _ fact261 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic59 _ _ _ Shared00.fact557 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact322 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic168 _ _ _ Shared00.fact541 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact323 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic169 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact541 fact297 («conditional_rule.sum-discrete-crowded-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact323 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact325 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic192 _ _ _ _ _ _ _ _ _ _ Shared00.fact559 fact270 Shared00.fact545 fact264 Shared00.fact531 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact326 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact327 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic67 _ _ _ fact327 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact329 : SecondCountableTopology (sp0) :=
  propLogic57 _ _ _ Shared00.fact558 fact269 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact330 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact331 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic58 _ _ _ fact330 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h674 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h669 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact329 fact331 h674
  exact h669
private theorem fact333 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic59 _ _ _ Shared00.fact537 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact334 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic59 _ _ _ Shared00.fact538 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact335 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic57 _ _ _ Shared00.fact534 fact279 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact336 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic57 _ _ _ Shared00.fact569 fact285 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact337 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic57 _ _ _ Shared00.fact526 fact281 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact338 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic57 _ _ _ Shared00.fact559 fact270 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty ℝ := by
  have h689 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition340 : Nonempty (ℝ × ℝ) := by
  have h690 : Nonempty ℝ := condition339
  let : Nonempty ℝ := h690
  have h691 : Nonempty ℝ := condition339
  let : Nonempty ℝ := h691
  have h688 : Nonempty (ℝ × ℝ) := inferInstance
  exact h688
private theorem fact341 : ¬(PreconnectedSpace (sp10)) :=
  have _h692 : Nonempty (ℝ × ℝ) := condition340
  have _h693 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact342 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h696 : Nonempty (ℝ × ℝ) := condition340
  have _h697 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact343 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic47 _ _ _ fact166 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact344 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact345 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic46 _ _ _ Shared03.fact172 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact346 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact345 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact347 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic47 _ _ _ fact171 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact348 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic47 _ _ _ fact173 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact349 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic47 _ _ _ fact175 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ fact180 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact351 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic47 _ _ _ fact184 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact352 : ¬(DiscreteTopology (sp10)) :=
  propLogic47 _ _ _ fact187 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact353 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic47 _ _ _ fact189 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact354 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact356 : ¬(CompactSpace (sp10)) :=
  propLogic47 _ _ _ fact193 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact357 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic47 _ _ _ fact195 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact358 : SigmaCompactSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact198 fact197 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic47 _ _ _ fact203 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact360 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogic61 _ _ _ _ fact177 fact228 fact202 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact361 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic52 _ _ _ Shared03.fact177 fact360 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact362 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h738 : Nonempty (ℝ × ℝ) := condition340
  have _h739 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic232 _ _ _ Shared03.fact182 fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact363 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact364 : SecondCountableTopology (sp10) :=
  propLogic68 _ _ _ Shared03.fact193 fact210 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact365 : ¬(TopologyByExample.OpenOrbitsSpace (sp10)) :=
  propLogic47 _ _ _ fact213 («conditional_rule.sum-open-orbits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact366 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic54 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp10)))
private theorem fact367 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact363 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic51 _ _ _ fact217 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact369 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic47 _ _ _ fact219 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h756 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h753 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact364 fact369 h756
  exact h753
private theorem fact371 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic46 _ _ _ Shared03.fact163 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact372 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact171 fact231 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact373 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact162 fact232 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact374 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact205 fact233 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact375 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact154 fact182 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact376 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact195 fact209 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact377 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact379 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact380 : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact381 : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact382 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact377 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact383 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem fact384 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact383 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact385 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem fact386 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact385 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic12 _ _ _ fact380 fact386 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact388 : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact383 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact389 : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact388 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact390 : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact391 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact392 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem fact393 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogic25 _ _ _ fact391 fact392 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact394 : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact395 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic24 _ _ _ fact390 fact394 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact396 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem fact397 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact398 : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact399 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic196 _ _ _ _ fact396 fact398 fact388 (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact400 : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact401 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact402 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem fact403 : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact404 : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic21 _ _ _ fact391 fact403 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact405 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogic9 _ _ _ fact397 fact403 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact406 : BaireSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact407 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition408 : Nonempty TopologyByExample.HyperbolicRegion := by
  have h811 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  exact h811
private theorem fact409 : ¬(Subsingleton TopologyByExample.HyperbolicRegion) :=
  have _h812 : Nonempty TopologyByExample.HyperbolicRegion := condition408
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact410 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  propLogic64 _ _ _ _ _ fact398 fact406 fact404 fact409 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact411 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem fact412 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact413 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact414 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem fact415 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h820 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * -
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h819 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) fact390 fact415 h820
  exact h819
private theorem fact417 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact418 : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact419 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic22 _ _ _ _ fact417 fact390 fact418 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact420 : PerfectlyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact421 : CompletelyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact422 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic19 _ _ _ _ fact390 fact421 fact419 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact423 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition424 : Nonempty (ℕ → Bool) := by
  have h835 : Nonempty (ℕ → Bool) := inferInstance
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition425 : Nonempty TopologyByExample.CombSpace := by
  have h837 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition426 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h836 : Nonempty (ℕ → Bool) := condition424
  let : Nonempty (ℕ → Bool) := h836
  have h838 : Nonempty TopologyByExample.CombSpace := condition425
  let : Nonempty TopologyByExample.CombSpace := h838
  have h834 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h834
private theorem fact427 : ¬(PreconnectedSpace (sp2)) :=
  have _h839 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition426
  have _h840 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact428 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h843 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition426
  have _h844 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact429 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic58 _ _ _ fact166 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact430 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact427 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact431 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic59 _ _ _ Shared00.fact300 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact432 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact433 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic58 _ _ _ fact171 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact434 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic58 _ _ _ fact173 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact435 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic58 _ _ _ fact175 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic58 _ _ _ fact180 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact437 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic58 _ _ _ fact184 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact438 : ¬(DiscreteTopology (sp2)) :=
  propLogic58 _ _ _ fact187 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact439 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic58 _ _ _ fact189 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact440 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact441 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact427 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact442 : ¬(CompactSpace (sp2)) :=
  propLogic58 _ _ _ fact193 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact443 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic58 _ _ _ fact195 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact444 : SigmaCompactSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact314 fact197 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact445 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic58 _ _ _ fact203 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact446 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic63 _ _ _ Shared00.fact301 fact360 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact447 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h883 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition426
  have _h884 : Nonempty TopologyByExample.InfiniteBroom := condition162
  propLogic224 _ _ _ _ _ Shared00.fact307 fact195 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact448 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact447 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact449 : SecondCountableTopology (sp2) :=
  propLogic57 _ _ _ Shared00.fact308 fact210 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact450 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic58 _ _ _ fact213 («conditional_rule.sum-open-orbits» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact451 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic54 _ _ _ fact449 fact450 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact452 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact448 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact453 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic67 _ _ _ fact217 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact454 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic58 _ _ _ fact219 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h901 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h898 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact449 fact454 h901
  exact h898
private theorem fact456 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact281 fact230 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact457 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact282 fact231 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact458 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact278 fact232 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact459 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact315 fact233 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact460 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact250 fact182 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact461 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic57 _ _ _ Shared00.fact312 fact209 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact462 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic55 _ _ _ fact199 fact171 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact463 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ fact462 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact464 : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact465 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact466 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic54 _ _ _ fact210 fact213 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact467 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact465 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h927 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h926 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogic83 (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) fact177 fact166 h927
  exact h926
private theorem fact469 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ Shared01.fact229 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact470 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic103 _ _ _ _ fact469 Shared01.fact228 Shared01.fact224 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact471 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared01.fact224 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact472 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic244 _ _ _ _ fact470 Shared01.fact228 fact471 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact473 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ Shared00.fact202 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact474 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact475 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact474 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact476 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact477 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition478 : Nonempty TopologyByExample.PolishInterlace.Space := by
  have h943 : Nonempty TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.nonempty
  exact h943
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition479 : Nonempty (ℕ → ℕ) := by
  have h945 : Nonempty (ℕ → ℕ) := inferInstance
  exact h945
private theorem fact480 : ¬(PreconnectedSpace (sp6)) :=
  have _h944 : Nonempty TopologyByExample.PolishInterlace.Space := condition478
  have _h946 : Nonempty (ℕ → ℕ) := condition479
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact481 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h949 : Nonempty TopologyByExample.PolishInterlace.Space := condition478
  have _h950 : Nonempty (ℕ → ℕ) := condition479
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact482 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic245 _ _ _ Shared00.fact49 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact483 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact480 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact484 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.completelyMetrizable
private theorem fact485 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact486 : T2Space TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact485 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact487 : T1Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact488 : T1Space (sp6) :=
  propLogic246 _ _ _ fact487 Shared00.fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact489 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.embeddableInRealLine
private theorem fact490 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_totallyDisconnected
private theorem fact491 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic44 _ _ _ fact489 fact490 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact492 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic173 _ _ _ fact491 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact493 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact488 fact492 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact494 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic173 _ _ _ fact490 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact495 : ¬(TotallySeparatedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic5 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact496 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic173 _ _ _ fact495 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact497 : T0Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact487 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact498 : ¬(ZeroDimensionalSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic34 _ _ _ fact497 fact495 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact499 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic173 _ _ _ fact498 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact500 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic245 _ _ _ Shared00.fact53 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact501 : ¬(DiscreteTopology (sp6)) :=
  propLogic245 _ _ _ Shared00.fact31 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact502 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact503 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic173 _ _ _ fact502 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact504 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact505 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic246 _ _ _ fact504 Shared00.fact44 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact506 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact481 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact507 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact480 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact508 : ¬(CompactSpace (sp6)) :=
  propLogic245 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact509 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic245 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact510 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic245 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact511 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
private theorem fact512 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic173 _ _ _ fact511 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact513 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_hasIsolatedPoint
private theorem fact514 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic176 _ _ _ fact513 Shared00.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact515 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1009 : Nonempty TopologyByExample.PolishInterlace.Space := condition478
  have _h1010 : Nonempty (ℕ → ℕ) := condition479
  propLogic190 _ _ _ _ _ fact490 Shared00.fact43 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact516 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact515 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact517 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic246 _ _ _ fact484 Shared00.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact518 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic246 _ _ _ fact489 Shared00.fact35 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact519 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_baire
private theorem fact520 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic247 _ _ _ _ _ fact517 fact518 fact509 fact519 (fun _ _ _ h4 ↦ «conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := (sp6)) (h4 := h4))
private theorem fact521 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact516 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact522 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic248 _ _ _ Shared00.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact523 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact524 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic246 _ _ _ fact523 Shared00.fact30 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact525 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact526 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic246 _ _ _ fact525 Shared00.fact36 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact527 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact528 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic246 _ _ _ fact527 Shared00.fact25 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact529 : SecondCountableTopology TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact530 : PerfectlyNormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact485 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact531 : CompletelyNormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact530 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact532 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic19 _ _ _ _ fact529 fact531 fact527 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact533 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic246 _ _ _ fact532 Shared00.fact57 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact534 : TopologicalSpace.SeparableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact535 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic246 _ _ _ fact534 Shared00.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition536 : Nonempty (sp6) := by
  have h1052 : Nonempty TopologyByExample.PolishInterlace.Space := condition478
  let : Nonempty TopologyByExample.PolishInterlace.Space := h1052
  have h1051 : Nonempty (sp6) := inferInstance
  exact h1051
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition537 : Nonempty Unit := by
  have h1054 : Nonempty Unit := inferInstance
  exact h1054
private theorem fact538 : ¬(PreconnectedSpace (sp4)) :=
  have _h1053 : Nonempty (sp6) := condition536
  have _h1055 : Nonempty Unit := condition537
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (Unit)))
private theorem fact539 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h1058 : Nonempty (sp6) := condition536
  have _h1059 : Nonempty Unit := condition537
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (Unit)))
private theorem fact540 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic59 _ _ _ fact482 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (Unit)))
private theorem fact541 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact538 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact542 : T1Space (sp4) :=
  propLogic57 _ _ _ fact488 Shared00.fact240 («conditional_rule.sum-t1» (X := (sp6)) (Y := (Unit)))
private theorem fact543 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic59 _ _ _ fact492 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (Unit)))
private theorem fact544 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact542 fact543 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact545 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic59 _ _ _ fact494 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (Unit)))
private theorem fact546 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic59 _ _ _ fact496 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (Unit)))
private theorem fact547 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic59 _ _ _ fact499 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact548 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic59 _ _ _ fact500 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (Unit)))
private theorem fact549 : ¬(DiscreteTopology (sp4)) :=
  propLogic59 _ _ _ fact501 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (Unit)))
private theorem fact550 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic59 _ _ _ fact503 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (Unit)))
private theorem fact551 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic57 _ _ _ fact505 Shared00.fact228 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (Unit)))
private theorem fact552 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact539 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact553 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact538 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact554 : ¬(CompactSpace (sp4)) :=
  propLogic59 _ _ _ fact508 («conditional_rule.sum-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact555 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic59 _ _ _ fact509 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact556 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic59 _ _ _ fact510 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact557 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic59 _ _ _ fact512 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (Unit)))
private theorem fact558 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic117 _ _ _ Shared00.fact230 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (Unit)))
private theorem fact559 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1100 : Nonempty (sp6) := condition536
  have _h1101 : Nonempty Unit := condition537
  propLogic149 _ _ _ fact482 Shared00.fact232 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp6)) (Y := (Unit)))
private theorem fact560 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact559 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact561 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic195 _ _ _ _ _ _ _ _ _ _ fact535 Shared00.fact237 fact514 Shared00.fact218 fact520 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp6)) (Y := (Unit)))
private theorem fact562 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact560 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact563 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic120 _ _ _ fact522 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (Unit)))
private theorem fact564 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_point
private theorem fact565 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic57 _ _ _ fact518 Shared00.fact215 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (Unit)))
private theorem fact566 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic57 _ _ _ fact524 Shared00.fact226 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (Unit)))
private theorem fact567 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic57 _ _ _ fact526 Shared00.fact227 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact568 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic57 _ _ _ fact528 Shared00.fact224 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact569 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic57 _ _ _ fact533 Shared00.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (Unit)))
private theorem fact570 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic57 _ _ _ fact517 Shared00.fact219 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (Unit)))
private theorem fact571 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic57 _ _ _ fact535 Shared00.fact237 («conditional_rule.sum-separable» (X := (sp6)) (Y := (Unit)))
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact2, fact3, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact20, fact22, fact24, fact25, fact34, fact35, fact36, fact45, fact46, fact47, fact49, fact48, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact54, fact55⟩, realises9⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact74, fact75, fact76, fact77, fact78, fact70, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact73, fact88, fact89, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_true fact78) (dec_true fact70) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact73) (dec_false fact88) (dec_false fact89) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact91, fact92⟩, realises19⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact94, fact95, fact96, fact97, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact98, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact115, fact116, fact117, fact118, fact119, fact122, fact121, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact98) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_true fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact122) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact127, fact128⟩, realises32⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact129, fact130, fact131, fact132, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact133, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact133) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact160, fact161⟩, realises34⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact164, fact165, fact167, fact168, fact170, fact172, fact174, fact176, fact181, fact185, fact188, fact190, fact169, fact191, fact192, fact194, fact196, fact198, fact204, fact205, fact206, fact207, fact215, fact216, fact218, fact221, fact220, fact222, fact223, fact224, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact164) (dec_false fact165) (dec_false fact167) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_false fact176) (dec_false fact181) (dec_false fact185) (dec_false fact188) (dec_false fact190) (dec_false fact169) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_true fact198) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact221) (dec_false fact220) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact235, fact236⟩, realises54⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact239, fact240, fact244, fact245, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact246, fact255, fact256, fact257, fact260, fact262, fact263, fact266, fact267, fact268, fact271, fact272, fact273, fact276, fact275, fact277, fact278, fact280, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact239) (dec_false fact240) (dec_true fact244) (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact246) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact260) (dec_false fact262) (dec_false fact263) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact276) (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_true fact280) (dec_true fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact287, fact288⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact290, fact291, fact292, fact293, fact296, fact299, fact301, fact303, fact310, fact312, fact313, fact315, fact295, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact328, fact332, fact331, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact296) (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact315) (dec_false fact295) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_false fact332) (dec_false fact331) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_true fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact337, fact338⟩, realises64⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact341, fact342, fact343, fact344, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact345, fact354, fact355, fact356, fact357, fact358, fact359, fact361, fact362, fact363, fact366, fact367, fact368, fact370, fact369, fact371, fact372, fact373, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact345) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact370) (dec_false fact369) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact375, fact376⟩, realises71⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨fact377, fact378, fact381, fact382, fact384, fact387, fact388, fact389, fact393, fact395, fact386, fact399, fact383, fact400, fact401, fact402, fact396, fact404, fact410, fact407, fact411, fact412, fact385, fact413, fact414, fact416, fact415, fact392, fact417, fact419, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false fact377) (dec_false fact378) (dec_true fact381) (dec_false fact382) (dec_false fact384) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact393) (dec_false fact395) (dec_false fact386) (dec_false fact399) (dec_false fact383) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact396) (dec_true fact404) (dec_false fact410) (dec_false fact407) (dec_false fact411) (dec_false fact412) (dec_false fact385) (dec_false fact413) (dec_false fact414) (dec_false fact416) (dec_false fact415) (dec_false fact392) (dec_true fact417) (dec_true fact419) (dec_true fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨fact405, fact423⟩, realises75⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact427, fact428, fact429, fact430, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact431, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact451, fact452, fact453, fact455, fact454, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact431) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact455) (dec_false fact454) (dec_true fact456) (dec_true fact457) (dec_true fact458) (dec_true fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact460, fact461⟩, realises106⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨fact177, fact178, fact166, fact462, fact463, fact171, fact173, fact175, fact180, fact184, fact187, fact189, fact229, fact464, fact201, fact193, fact195, fact197, fact203, fact360, fact212, fact465, fact466, fact467, fact217, fact468, fact219, fact230, fact231, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true fact177) (dec_false fact178) (dec_false fact166) (dec_false fact462) (dec_false fact463) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact180) (dec_false fact184) (dec_false fact187) (dec_false fact189) (dec_true fact229) (dec_false fact464) (dec_false fact201) (dec_false fact193) (dec_false fact195) (dec_true fact197) (dec_false fact203) (dec_false fact360) (dec_false fact212) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact217) (dec_false fact468) (dec_false fact219) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨fact182, fact209⟩, realises109⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨Shared00.fact184, Shared00.fact202, Shared00.fact200, fact472, fact470, Shared01.fact266, Shared01.fact264, Shared00.fact212, Shared01.fact246, Shared01.fact228, Shared00.fact189, Shared00.fact204, Shared00.fact197, fact473, Shared00.fact196, Shared01.fact224, Shared01.fact243, Shared01.fact236, Shared01.fact257, Shared00.fact198, fact474, fact475, fact476, fact477, Shared00.fact206, Shared00.fact199, Shared00.fact194, Shared00.fact188, Shared00.fact195, Shared01.fact247, Shared00.fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false Shared00.fact184) (dec_false Shared00.fact202) (dec_false Shared00.fact200) (dec_false fact472) (dec_false fact470) (dec_true Shared01.fact266) (dec_true Shared01.fact264) (dec_true Shared00.fact212) (dec_true Shared01.fact246) (dec_true Shared01.fact228) (dec_false Shared00.fact189) (dec_true Shared00.fact204) (dec_true Shared00.fact197) (dec_false fact473) (dec_false Shared00.fact196) (dec_false Shared01.fact224) (dec_false Shared01.fact243) (dec_true Shared01.fact236) (dec_false Shared01.fact257) (dec_true Shared00.fact198) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false Shared00.fact206) (dec_true Shared00.fact199) (dec_true Shared00.fact194) (dec_true Shared00.fact188) (dec_true Shared00.fact195) (dec_true Shared01.fact247) (dec_true Shared00.fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared01.fact230, Shared01.fact261⟩, realises168⟩
-- 0000000000001000000000000011111: interlaced-intervals-plus-baire
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (¬(PreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) := ⟨fact480, fact481, fact482, fact483, fact493, fact492, fact494, fact496, fact499, fact500, fact501, fact503, fact505, fact506, fact507, fact508, fact509, fact510, fact512, fact514, fact515, fact516, fact520, fact521, fact522, fact519, fact518, fact524, fact526, fact528, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  Core.mk_realises 2080378880 (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact493) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact503) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact512) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact519) (dec_true fact518) (dec_true fact524) (dec_true fact526) (dec_true fact528) (dec_true fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), inferInstance, ⟨fact517, fact535⟩, realises228⟩
-- 0000000000001000000100000011111: interlaced-intervals-plus-baire-and-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(PreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(DiscreteTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(ContractibleSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(CompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) := ⟨fact538, fact539, fact540, fact541, fact544, fact543, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  Core.mk_realises 2080903168 (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact544) (dec_false fact543) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_true fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_true fact566) (dec_true fact567) (dec_true fact568) (dec_true fact569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), inferInstance, ⟨fact570, fact571⟩, realises229⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
