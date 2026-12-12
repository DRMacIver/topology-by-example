/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.AbelianCog
import TopologyByExample.Theorems.AbelianOrbitFinite
import TopologyByExample.Theorems.AbelianSummands
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.CdhLocalConnectedness
import TopologyByExample.Theorems.CdhOrbits
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClopenComposition
import TopologyByExample.Theorems.ClopenFixedOrbit
import TopologyByExample.Theorems.ClopenLocalHomogeneity
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.ClosedExtensionObstructions
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelianFinite
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactInterior
import TopologyByExample.Theorems.CompactOpenHomeoProducts
import TopologyByExample.Theorems.CompactOrbitCounts
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactStrongTransitivity
import TopologyByExample.Theorems.CompactUniqueEffros
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableClopens
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CountableOpenOrbits
import TopologyByExample.Theorems.CountableSharpAction
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.DuplicateCovering
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtensionBiconnected
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FiniteOrbitsRank
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.FunctionHomeoFixed
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HarvestedImplications
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.IsolatedComposition
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.NagataSmirnov
import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenExtensionArcs
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OpenOrbitDomain
import TopologyByExample.Theorems.OpenOrbitSeparation
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesGlue
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PolishSpacesZeroDimClose
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.PowerGroups
import TopologyByExample.Theorems.PrespectralPower
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RefinementSequences
import TopologyByExample.Theorems.RegularSigmaBasis
import TopologyByExample.Theorems.ScatteredActions
import TopologyByExample.Theorems.ScatteredAnticompact
import TopologyByExample.Theorems.SeparatedActions
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SharpOrbits
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TorsionOrbits
import TopologyByExample.Theorems.TriageBatch10Theorems
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TriageBatch7Theorems
import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueTranslations
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WeightBounds
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared definitions, propositional schemas and deduction templates for study witnesses.

The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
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
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
@[expose] public section
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition at each coordinate of the ordered study. -/
def studyProperty (X : Type u) [TopologicalSpace X] (i : Fin 23) : Prop := (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then (TopologyByExample.RigidSpace X) else (TopologyByExample.FiniteHomeomorphismGroup X)) else (if i.val < 3 then (TopologyByExample.CountableHomeomorphismGroup X) else (if i.val < 4 then (TopologyByExample.AbelianHomeomorphismGroup X) else (TopologyByExample.TorsionHomeomorphismGroup X)))) else (if i.val < 8 then (if i.val < 6 then (TopologyByExample.CompactOpenHomeoGroup X) else (if i.val < 7 then (TopologyByExample.HomogeneousSpace X) else (TopologyByExample.BihomogeneousSpace X))) else (if i.val < 9 then (TopologyByExample.StronglyTwoHomogeneousSpace X) else (if i.val < 10 then (TopologyByExample.UniquelyHomogeneousSpace X) else (TopologyByExample.FinitelyManyOrbitsSpace X))))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then (TopologyByExample.OpenOrbitsSpace X) else (if i.val < 13 then (TopologyByExample.HomeomorphismFixedPointProperty X) else (TopologyByExample.StronglyLocallyHomogeneousSpace X))) else (if i.val < 15 then (TopologyByExample.CountableDenseHomogeneousSpace X) else (if i.val < 16 then (TopologyByExample.AdmitsTopologicalGroupStructure X) else (T1Space X)))) else (if i.val < 20 then (if i.val < 18 then (T2Space X) else (if i.val < 19 then (CompactSpace X) else (PreconnectedSpace X))) else (if i.val < 21 then (TopologicalSpace.MetrizableSpace X) else (if i.val < 22 then (DiscreteTopology X) else (Finite X))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the ordered study properties on a topological space. -/
noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin 23 → Bool := fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The ambient hypotheses assumed for every space in this study. -/
def ambient (X : Type u) [TopologicalSpace X] : Prop := (T0Space X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem dec_true {p : Prop} (h : p) : @decide p (Classical.propDecidable _) = true :=
  (@decide_eq_true_eq p (Classical.propDecidable _)).mpr h
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem dec_false {p : Prop} (h : ¬p) : @decide p (Classical.propDecidable _) = false :=
  (@decide_eq_false_iff_not p (Classical.propDecidable _)).mpr h
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem mk_realises {X : Type u} [TopologicalSpace X] (w : Nat) (h0 : @decide (TopologyByExample.RigidSpace X) (Classical.propDecidable _) = w.testBit 0) (h1 : @decide (TopologyByExample.FiniteHomeomorphismGroup X) (Classical.propDecidable _) = w.testBit 1) (h2 : @decide (TopologyByExample.CountableHomeomorphismGroup X) (Classical.propDecidable _) = w.testBit 2) (h3 : @decide (TopologyByExample.AbelianHomeomorphismGroup X) (Classical.propDecidable _) = w.testBit 3) (h4 : @decide (TopologyByExample.TorsionHomeomorphismGroup X) (Classical.propDecidable _) = w.testBit 4) (h5 : @decide (TopologyByExample.CompactOpenHomeoGroup X) (Classical.propDecidable _) = w.testBit 5) (h6 : @decide (TopologyByExample.HomogeneousSpace X) (Classical.propDecidable _) = w.testBit 6) (h7 : @decide (TopologyByExample.BihomogeneousSpace X) (Classical.propDecidable _) = w.testBit 7) (h8 : @decide (TopologyByExample.StronglyTwoHomogeneousSpace X) (Classical.propDecidable _) = w.testBit 8) (h9 : @decide (TopologyByExample.UniquelyHomogeneousSpace X) (Classical.propDecidable _) = w.testBit 9) (h10 : @decide (TopologyByExample.FinitelyManyOrbitsSpace X) (Classical.propDecidable _) = w.testBit 10) (h11 : @decide (TopologyByExample.OpenOrbitsSpace X) (Classical.propDecidable _) = w.testBit 11) (h12 : @decide (TopologyByExample.HomeomorphismFixedPointProperty X) (Classical.propDecidable _) = w.testBit 12) (h13 : @decide (TopologyByExample.StronglyLocallyHomogeneousSpace X) (Classical.propDecidable _) = w.testBit 13) (h14 : @decide (TopologyByExample.CountableDenseHomogeneousSpace X) (Classical.propDecidable _) = w.testBit 14) (h15 : @decide (TopologyByExample.AdmitsTopologicalGroupStructure X) (Classical.propDecidable _) = w.testBit 15) (h16 : @decide (T1Space X) (Classical.propDecidable _) = w.testBit 16) (h17 : @decide (T2Space X) (Classical.propDecidable _) = w.testBit 17) (h18 : @decide (CompactSpace X) (Classical.propDecidable _) = w.testBit 18) (h19 : @decide (PreconnectedSpace X) (Classical.propDecidable _) = w.testBit 19) (h20 : @decide (TopologicalSpace.MetrizableSpace X) (Classical.propDecidable _) = w.testBit 20) (h21 : @decide (DiscreteTopology X) (Classical.propDecidable _) = w.testBit 21) (h22 : @decide (Finite X) (Classical.propDecidable _) = w.testBit 22) :
    studyRow X = (fun i : Fin 23 ↦ w.testBit i.val) := by
  funext i
  fin_cases i <;> assumption
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic0 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic1 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic8 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P4) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic9 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic10 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic11 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic12 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P2) → (P3) → (P4) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic13 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic14 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic15 (P1 P2 P3 : Prop) : (¬(P3)) → (P2) → ((P1) → (¬(P3)) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic16 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P3) → ((P2) → (P1) → (P3) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic17 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic18 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic19 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic20 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic21 (P1 P2 P3 P4 P5 P6 : Prop) : (P1) → (P4) → (P5) → (¬(P3)) → (¬(P2)) → ((P1) → (P6) → (P4) → (P5) → (¬(P3)) → (P2)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic22 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic23 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic24 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic25 (P1 P2 P3 P4 P5 P6 P7 P8 : Prop) : (P4) → (P1) → ((((P8) → False) ∧ ((P7) → (P6)) ∧ ((P3) → (P2)) ∧ ((P4) → (P1) → (P5)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic26 (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic27 (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic28 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic29 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic30 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic31 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic32 (P1 P2 : Prop) : (P1) → (P1) → (((P2) ↔ (P1) ∧ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic33 (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic34 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic35 (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic36 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P5) → (¬(P3)) → ((P1) → (P4) → (P5) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic37 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic38 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic39 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic40 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic41 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic42 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic43 (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic44 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic45 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P2) → (¬(P5)) → ((P4) → (P3) → (P2) → (P1) → (P5)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic46 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic47 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic48 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (¬(P2)) → (¬(P3))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic49 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (¬(P2)) → (¬(P3))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic50 (P1 P2 P3 P4 : Prop) : ((((P2) → False) ∧ ((P3) → False) ∧ ((P1) → False) ∧ ((P4) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic51 (P1 P2 P3 P4 : Prop) : (¬(P1)) → ((((P1) ∨ (P4)) ∧ ((P3) → (P2)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic52 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P2) → (P3) → ((P4) → (P5) → (P2) → (P3) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic53 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic54 (P1 P2 P3 P4 : Prop) : ((((P2) → False) ∧ ((P3) → False) ∧ ((P1) → False) ∧ ((P4) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic55 (P1 P2 : Prop) : ((((P1) → False) ∧ ((P2) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic56 (P1 P2 P3 P4 : Prop) : ((((P2) → False) ∧ ((P3) → False) ∧ ((P1) → False) ∧ ((P4) → False))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic57 (P1 P2 P3 P4 : Prop) : ((((P2) → False) ∧ ((P3) → False) ∧ ((P1) → False) ∧ ((P4) → False))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic58 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic59 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → (P4) → (¬(P3)) → ((P2) → (P5) → (P4) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic60 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic61 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic62 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic63 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic64 (P1 P2 P3 P4 P5 P6 : Prop) : (P1) → (P6) → (P2) → (P4) → (¬(P5)) → ((P1) → (P6) → (P2) → (P4) → (P3) → (P5)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic65 (P1 P2 P3 P4 : Prop) : (P3) → (P2) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic66 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P4)) → ((P3) → (P1) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic67 (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P2)) → ((P4) → (P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic68 (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic69 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P1) → (P4) → (¬(P2)) → ((P5) → (P1) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic70 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic71 (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic72 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic73 (P1 P2 P3 : Prop) : (¬(P2)) → (P1) → ((P3) → (¬(P2)) → (¬(P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic74 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (P4) → ((P2) → (P3) → (P4) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic75 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → (P1) → (¬(P4)) → ((P3) → (P2) → (P5) → (P1) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic76 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P4)) → ((P1) → (P2) → (P3) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic77 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (¬(P1)) → (P3)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic78 (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic79 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic80 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic81 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic82 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P2) → (P3) → ((((P4) → (P5) → (P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic83 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic84 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((((P1) → (P4) → (P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic85 (P1 P2 P3 : Prop) : (P2) → (P3) → (((P1) ↔ (P2) ∧ (P3))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic86 (P1 P2 : Prop) : (¬(P1)) → ((¬(P2)) → (P1)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic87 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P1) → (P11) → ((((P9) → (P10) → (P1) → (P11) → (P2) → (P3)) ∧ ((P9) → (P10) → (P1) → (P11) → (P2) → (P4)) ∧ ((P1) → (P11) → (P7) → (P8) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic88 (P1 : Prop) : ((((P1) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic89 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic90 (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P3)) → ((P2) → (¬(P1)) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic91 (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic92 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((((P1) → (P4) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic93 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic94 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P1)) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic95 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P11) → (P1) → ((((P9) → (P10) → (P11) → (P1) → (P2) → (P3)) ∧ ((P9) → (P10) → (P11) → (P1) → (P2) → (P4)) ∧ ((P11) → (P1) → (P7) → (P8) → (P6)) ∧ ((P11) → (P1) → (P5) → False))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic96 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((((P3) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic97 (P1 P2 P3 : Prop) : (¬(P2)) → (¬(P3)) → ((((P1) → (P2) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic98 (P1 P2 P3 : Prop) : (¬(P2)) → (P3) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic99 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic100 (P1 P2 P3 P4 P5 : Prop) : (¬(P3)) → (P2) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P1) → (P3)) ∧ ((P5) → (P1) → (P4)) ∧ ((P4) → (P1) → (P5)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic101 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic102 (P1 P2 P3 : Prop) : (P3) → (P2) → (((P1) ↔ (P3) ∧ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic103 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((((P1) → (P3) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic104 (P1 P2 P3 : Prop) : (¬(P3)) → (P2) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic105 (P1 P2 : Prop) : ((((P1) → False) ∧ ((P2) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic106 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((((P1) → (P4) → (P2) ∨ (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic107 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic108 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P3) → (P2) → ((((P4) → (P5) → (P3) → (P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic109 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P1) → (P11) → ((((P10) → (P9) → (P1) → (P11) → (P2) → (P4)) ∧ ((P10) → (P9) → (P1) → (P11) → (P2) → (P3)) ∧ ((P1) → (P11) → (P8) → (P7) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic110 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic111 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P10) → (P9) → (P1) → (P11) → (¬(P3)) → ((((P10) → (P9) → (P1) → (P11) → (P2) → (P4)) ∧ ((P10) → (P9) → (P1) → (P11) → (P2) → (P3)) ∧ ((P1) → (P11) → (P8) → (P7) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic112 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P9) → (P10) → (P1) → (P11) → (¬(P4)) → ((((P9) → (P10) → (P1) → (P11) → (P2) → (P3)) ∧ ((P9) → (P10) → (P1) → (P11) → (P2) → (P4)) ∧ ((P1) → (P11) → (P7) → (P8) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic113 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P5)) → ((((P1) → (P3) → (P4)) ∧ ((P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic114 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P9) → (P10) → (P1) → (P11) → (¬(P3)) → ((((P9) → (P10) → (P1) → (P11) → (P2) → (P3)) ∧ ((P9) → (P10) → (P1) → (P11) → (P2) → (P4)) ∧ ((P1) → (P11) → (P7) → (P8) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic115 (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic116 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P11) → (P1) → ((((P10) → (P9) → (P11) → (P1) → (P2) → (P4)) ∧ ((P10) → (P9) → (P11) → (P1) → (P2) → (P3)) ∧ ((P11) → (P1) → (P8) → (P7) → (P6)) ∧ ((P11) → (P1) → (P5) → False))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic117 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P7) → (P6) → (P1) → (¬(P4)) → ((((P7) → (P6) → (P3) → (P2) → (P5)) ∧ ((P7) → (P6) → (P3) → (P1) → (P4)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic118 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P2) → (P3) → (¬(P5)) → ((((P4) → (P2) → (P3) → (P5) ∨ (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic119 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((((P4) → (P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic120 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P5)) → ((((P2) → (P3) → (P5)) ∧ ((P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic121 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P3) → (P6) → (P7) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)) ∧ ((P3) → (P6) → (P7) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic122 (P1 P2 P3 P4 P5 P6 P7 P8 : Prop) : (P8) → (P7) → (P3) → (P6) → (P1) → (¬(P5)) → (¬(P4)) → ((P8) → (P7) → (P2) → (P3) → (P6) → (P1) → (¬(P5)) → (P4)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic123 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P5) → (¬(P2)) → ((((P1) → (P4) → (P5) → (P2) ∨ (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic124 (P1 P2 P3 P4 P5 : Prop) : (¬(P4)) → (P5) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P1) → (P2)) ∧ ((P4) → (P1) → (P5)) ∧ ((P5) → (P1) → (P4)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic125 (P1 P2 P3 P4 : Prop) : (P1) → (¬(P4)) → (¬(P3)) → ((((P1) → (P2) → (P4) ∨ (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic126 (P1 P2 P3 P4 P5 P6 : Prop) : (P3) → (P2) → (P5) → (P6) → (¬(P1)) → ((((P3) → (P2) → (P5) → (P6) → (P1) ∨ (P4)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic127 (P1 P2 P3 P4 P5 P6 : Prop) : (P6) → (P2) → (P4) → (P5) → (¬(P1)) → ((((P6) → (P2) → (P4) → (P5) → (P1) ∨ (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic128 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (¬(P1)) → (¬(P5)) → ((((P3) → (P2) → (P4) → (P1) ∨ (P5)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic129 (P1 P2 P3 : Prop) : (¬(P2)) → (¬(P3)) → ((((P2) → (P1)) ∧ ((P3) → (P1)) ∧ ((P1) → (P2) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic130 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P2) → (¬(P5)) → ((((P4) → (P3) → (P2) → (P5) ∨ (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic131 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → ((((P1) → (P5) → (P3)) ∧ ((P4) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic132 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → ((((P4) → (P3) → (P1)) ∧ ((P2) → (P5) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic133 (P1 P2 P3 P4 P5 P6 : Prop) : (P2) → (P6) → (P3) → (P5) → (¬(P1)) → ((P2) → (P6) → (P3) → (P5) → (P4) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic134 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P3)) ∧ ((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic135 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P3) → (P1) → ((((P4) → (P5) → (P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic136 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P1) → (P11) → ((((P10) → (P9) → (P1) → (P11) → (P3) → (P4)) ∧ ((P10) → (P9) → (P1) → (P11) → (P3) → (P2)) ∧ ((P1) → (P11) → (P8) → (P6) → (P7)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic137 (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic138 (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic139 (P1 P2 P3 : Prop) : (P3) → (P1) → (((P2) ↔ (P3) ∧ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic140 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P3)) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P1) → (P2)) ∧ ((P4) → (P1) → (P5)) ∧ ((P5) → (P1) → (P4)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic141 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic142 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → (P10) → (P4) → (P5) → (¬(P3)) → ((((P9) → (P10) → (P4) → (P5) → (P1) → (P2)) ∧ ((P9) → (P10) → (P4) → (P5) → (P1) → (P3)) ∧ ((P4) → (P5) → (P7) → (P8) → (P6)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic143 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P6) → (P7) → (P4) → (¬(P2)) → ((((P6) → (P7) → (P4) → (P1) → (P2)) ∧ ((P6) → (P7) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic144 (P1 P2 : Prop) : (P1) → ((((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic145 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P3) → (P2)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic146 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic147 (P1 P2 P3 : Prop) : (¬(P1)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic148 (P1 P2 P3 : Prop) : (¬(P1)) → (P3) → ((((P3) → (P1) ∨ (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic149 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic150 (P1 P2 P3 P4 : Prop) : (P2) → (¬(P1)) → ((((P2) → (P1) ∨ (P3)) ∧ ((P2) → (P4) → (P1)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic151 (P1 P2 P3 P4 : Prop) : (P2) → (¬(P1)) → ((((P2) → (P1) ∨ (P3)) ∧ ((P2) → (P4) → (P1)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic152 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P1) → (¬(P5)) → (¬(P2)) → ((P3) → (P4) → (P1) → (¬(P5)) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic153 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P4) → ((((P5) → (P2) → (P1)) ∧ ((P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic154 (P1 P2 : Prop) : ((((P2) → False) ∧ ((P1) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic155 (P1 P2 : Prop) : ((((P2) → False) ∧ ((P1) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic156 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic157 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic158 (P1 P2 P3 P4 : Prop) : (P3) → (P2) → (¬(P1)) → ((((P3) → (P2) → (P4) → (P1)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic159 (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic160 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P6) → (P7) → (P2) → (¬(P5)) → ((((P6) → (P7) → (P3) → (P1) → (P4)) ∧ ((P6) → (P7) → (P3) → (P2) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic161 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P10) → (P9) → (P1) → (P11) → (¬(P4)) → ((((P10) → (P9) → (P1) → (P11) → (P2) → (P4)) ∧ ((P10) → (P9) → (P1) → (P11) → (P2) → (P3)) ∧ ((P1) → (P11) → (P8) → (P7) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic162 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P6) → (P7) → (P1) → (¬(P4)) → ((((P6) → (P7) → (P3) → (P1) → (P4)) ∧ ((P6) → (P7) → (P3) → (P2) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic163 (P1 P2 P3 P4 P5 : Prop) : (¬(P5)) → (P4) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P1) → (P3)) ∧ ((P5) → (P1) → (P4)) ∧ ((P4) → (P1) → (P5)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic164 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P7) → (P6) → (P2) → (¬(P5)) → ((((P7) → (P6) → (P3) → (P2) → (P5)) ∧ ((P7) → (P6) → (P3) → (P1) → (P4)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic165 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P4)) → ((((P2) → (P5) → (P4)) ∧ ((P1) → (P5) → (P3)))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic166 (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic167 (P1 P2 : Prop) : (P2) → ((((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic168 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((((P3) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic169 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic170 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P7) → (P6) → (P4) → (¬(P2)) → ((((P7) → (P6) → (P5) → (P1) → (P3)) ∧ ((P7) → (P6) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic171 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic172 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P10) → (P9) → (¬(P5)) → (P4) → (¬(P3)) → ((((P10) → (P9) → (P4) → (P1) → (P5) ∨ (P3)) ∧ ((P10) → (P9) → (P4) → (P1) → (P5) ∨ (P2)) ∧ ((P4) → (P8) → (P7) → (P5) ∨ (P6)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic173 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (¬(P3)) → ((P2) → (P1) → (P5) → (P4) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic174 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P4) → (P3) → ((((P1) → (P5) → (P4) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic175 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P7) → (P6) → (P5) → (¬(P3)) → ((((P7) → (P6) → (P5) → (P1) → (P3)) ∧ ((P7) → (P6) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic176 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P3) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic177 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P10) → (P9) → (P11) → (P1) → (¬(P3)) → ((((P10) → (P9) → (P11) → (P1) → (P2) → (P4)) ∧ ((P10) → (P9) → (P11) → (P1) → (P2) → (P3)) ∧ ((P11) → (P1) → (P8) → (P7) → (P6)) ∧ ((P11) → (P1) → (P5) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic178 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P3) → (P4) → ((((P1) → (P5) → (P3) → (P4) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic179 (P1 P2 P3 P4 : Prop) : (P3) → (P2) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic180 (P1 P2 P3 P4 : Prop) : (¬(P4)) → ((((P4) ∨ (P2)) ∧ ((P1) → (P3)) ∧ ((P3) → (P1)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic181 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (P1) → (¬(P4)) → ((P3) → (P2) → (P5) → (P1) → (P4)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic182 (P1 P2 P3 P4 P5 P6 : Prop) : (P2) → (P1) → (P6) → (P4) → (¬(P3)) → ((P2) → (P5) → (P1) → (P6) → (P4) → (P3)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic183 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P1)) ∧ ((P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic184 (P1 P2 P3 : Prop) : (P1) → (P3) → (((P2) ↔ (P1) ∧ (P3))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic185 (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic186 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P6) → (P7) → (P5) → (¬(P3)) → ((((P6) → (P7) → (P4) → (P1) → (P2)) ∧ ((P6) → (P7) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic187 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P3) → (P1) → (¬(P2))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic188 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((((P2) → (P3) ∨ (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic189 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P1) → (¬(P3)) → ((P2) → (P5) → (P4) → (P1) → (P3)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic190 (P1 P2 : Prop) : (P2) → ((((P2) → (P1) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic191 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P11) → (P1) → (P8) → (P7) → ((((P10) → (P9) → (P11) → (P1) → (P2) → (P4)) ∧ ((P10) → (P9) → (P11) → (P1) → (P2) → (P3)) ∧ ((P11) → (P1) → (P8) → (P7) → (P6)) ∧ ((P11) → (P1) → (P5) → False))) → (P6) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic192 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P3) → (¬(P5)) → ((((P1) → (P4) → (P3) → (P5) ∨ (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic193 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P4) → (¬(P2)) → ((((P1) → (P5) → (P4) → (P2) ∨ (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic194 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P2) → ((((P5) → (P2) → (P1)) ∧ ((P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic195 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P3) → (P4) → (¬(P5)) → ((((P1) → (P3) → (P4) → (P5) ∨ (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic196 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P9) → (P10) → (P11) → (P1) → (¬(P4)) → ((((P9) → (P10) → (P11) → (P1) → (P2) → (P3)) ∧ ((P9) → (P10) → (P11) → (P1) → (P2) → (P4)) ∧ ((P11) → (P1) → (P7) → (P8) → (P6)) ∧ ((P11) → (P1) → (P5) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic197 (P1 P2 P3 : Prop) : (P2) → (P1) → (((P3) ↔ (P2) ∧ (P1))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic198 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P11) → (P1) → (P7) → (P6) → ((((P10) → (P9) → (P11) → (P1) → (P4) → (P3)) ∧ ((P10) → (P9) → (P11) → (P1) → (P4) → (P2)) ∧ ((P11) → (P1) → (P7) → (P6) → (P8)) ∧ ((P11) → (P1) → (P5) → False))) → (P8) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic199 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P4) → (P5) → (P8) → (P7) → ((((P10) → (P9) → (P4) → (P5) → (P1) → (P3)) ∧ ((P10) → (P9) → (P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P8) → (P7) → (P6)))) → (P6) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic200 (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic201 (P1 P2 P3 P4 P5 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P1) → (P3)) ∧ ((P5) → (P1) → (P4)) ∧ ((P4) → (P1) → (P5)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic202 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic203 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic204 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic205 (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic206 (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic207 (P1 P2 : Prop) : (¬(P1)) → (¬(P1)) → ((((P2) → (P1) ∨ (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic208 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic209 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic210 (P1 P2 P3 P4 P5 : Prop) : (P1) → (¬(P4)) → ((((P1) → (P3) → (P4)) ∧ ((P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic211 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P3) → (P2) → (¬(P4)) → ((P5) → (P3) → (P1) → (P2) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic212 (P1 P2 P3 P4 : Prop) : (¬(P4)) → (¬(P3)) → (¬(P2)) → ((¬(P4)) → (P1) → (¬(P3)) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic213 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P2) → (P1) → (¬(P5)) → ((((P4) → (P2) → (P1) → (P5) ∨ (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic214 (P1 P2 P3 P4 P5 : Prop) : (P5) → (¬(P4)) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P1) → (P3)) ∧ ((P5) → (P1) → (P4)) ∧ ((P4) → (P1) → (P5)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic215 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((((P1) → (P3) → (P2) ∨ (P4)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic216 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 P12 P13 : Prop) : (P13) → (P12) → (P5) → (¬(P6)) → (¬(P1)) → ((((P13) → (P12) → (P5) → (P3) → (P6) ∨ (P2)) ∧ ((P13) → (P12) → (P5) → (P3) → (P6) ∨ (P1)) ∧ ((P5) → (P10) → (P9) → (P6) ∨ (P11)) ∧ ((P7) → (P8) → (P4)) ∧ ((P6) → (P8) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic217 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic218 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (P4) → ((P2) → (P1) → (P5) → (P4) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic219 (P1 P2 P3 P4 P5 : Prop) : (P4) → (¬(P5)) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P1) → (P2)) ∧ ((P4) → (P1) → (P5)) ∧ ((P5) → (P1) → (P4)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic220 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 P12 P13 : Prop) : (P12) → (P13) → (P4) → (¬(P7)) → (¬(P3)) → ((((P12) → (P13) → (P4) → (P1) → (P7) ∨ (P2)) ∧ ((P12) → (P13) → (P4) → (P1) → (P7) ∨ (P3)) ∧ ((P4) → (P10) → (P11) → (P7) ∨ (P9)) ∧ ((P6) → (P8) → (P5)) ∧ ((P7) → (P8) → (P4)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic221 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 P12 P13 : Prop) : (P13) → (P12) → (P5) → (¬(P6)) → (¬(P2)) → ((((P13) → (P12) → (P5) → (P1) → (P6) ∨ (P3)) ∧ ((P13) → (P12) → (P5) → (P1) → (P6) ∨ (P2)) ∧ ((P5) → (P11) → (P10) → (P6) ∨ (P9)) ∧ ((P7) → (P8) → (P4)) ∧ ((P6) → (P8) → (P5)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic222 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 P12 P13 : Prop) : (P5) → (¬(P6)) → (P11) → (P10) → ((((P13) → (P12) → (P5) → (P1) → (P6) ∨ (P3)) ∧ ((P13) → (P12) → (P5) → (P1) → (P6) ∨ (P2)) ∧ ((P5) → (P11) → (P10) → (P6) ∨ (P9)) ∧ ((P7) → (P8) → (P4)) ∧ ((P6) → (P8) → (P5)))) → (P9) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic223 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic224 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P3)) → ((P2) → (P1) → (P4) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic225 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P4)) → ((P2) → (P1) → (P3) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic226 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P3) → (P1) → (P2)) ∧ ((P2) → (P3)) ∧ ((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic227 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P4) → (¬(P3)) → ((P1) → (P5) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic228 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P1) → (P11) → (P7) → (P8) → ((((P9) → (P10) → (P1) → (P11) → (P2) → (P3)) ∧ ((P9) → (P10) → (P1) → (P11) → (P2) → (P4)) ∧ ((P1) → (P11) → (P7) → (P8) → (P6)) ∧ ((P1) → (P11) → (P5) → False))) → (P6) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic229 (P1 P2 : Prop) : (¬(P1)) → (¬(P1)) → ((((P1) → (P2)) ∧ ((P1) → (P2)) ∧ ((P2) → (P1) ∨ (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic230 (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P3)) → ((((P1) → (P2)) ∧ ((P3) → (P2)) ∧ ((P2) → (P1) ∨ (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic231 (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P2)) → ((P3) → (P4) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic232 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → (P10) → (¬(P5)) → (P4) → (¬(P2)) → ((((P9) → (P10) → (P4) → (P1) → (P5) ∨ (P2)) ∧ ((P9) → (P10) → (P4) → (P1) → (P5) ∨ (P3)) ∧ ((P4) → (P7) → (P8) → (P5) ∨ (P6)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic233 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic234 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (P3) → ((P2) → (P4) → (P3) → (P1)) → (P1) := by
  classical
  tauto

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-hfpp-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
  TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegularSpace_of_admitsGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
  TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-abelian-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.duplicateExtension X).abelian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countable-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.duplicateExtension X).countableGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-discrete» (X : Type _) [TopologicalSpace X] :
    (DiscreteTopology (TopologyByExample.AlexandroffDuplicate X)) ↔ (DiscreteTopology X) :=
  TopologyByExample.AlexandroffDuplicate.discreteTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.AlexandroffDuplicate X)) ↔ (Finite X) :=
  TopologyByExample.AlexandroffDuplicate.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-finite-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.duplicateExtension X).finiteGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.AlexandroffDuplicate X) :=
  TopologyByExample.AlexandroffDuplicate.finiteOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-homeomorphism-fixed-point-property» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
  TopologyByExample.AlexandroffDuplicate.reflectHFPP

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-lindelof» (X : Type _) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (LindelofSpace X) :=
  TopologyByExample.AlexandroffDuplicate.lindelofSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-open-orbits» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.AlexandroffDuplicate X)) → (DiscreteTopology X)) :=
  TopologyByExample.AlexandroffDuplicate.discrete_of_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-rigid» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.RigidSpace X)) :=
  (TopologyByExample.HomeoGroups.duplicateExtension X).rigid

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T0Space X) :=
  TopologyByExample.AlexandroffDuplicate.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T1Space X) :=
  TopologyByExample.AlexandroffDuplicate.t1Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T2Space X) :=
  TopologyByExample.AlexandroffDuplicate.t2Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-torsion-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.duplicateExtension X).torsion

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-totally-separated» (X : Type _) [TopologicalSpace X] :
    (TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TotallySeparatedSpace X) :=
  TopologyByExample.AlexandroffDuplicate.totallySeparatedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-first-countable» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-compact» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-t1-implies-discrete» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
  TopologyByExample.AlmostDiscreteSpace.countable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
  TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.finite_orbits_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-hfpp» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
  TopologyByExample.almostDiscrete_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-not-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
  TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-not-open-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(TopologyByExample.OpenOrbitsSpace X) :=
  TopologyByExample.almostDiscrete_not_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.AlmostDiscreteSpace.scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-sigma-compact-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
  TopologyByExample.AnticompactSpace.countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.arc-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.at-least-three-points-implies-nontrivial» (X : Type _) [TopologicalSpace X] (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
  TopologyByExample.SmallCardinalities.not_subsingleton h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-nonempty-implies-second-category» (X : Type _) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
  TopologyByExample.not_isMeagre_univ_of_baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.bihomogeneous-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.PolishSpaces.bihomogeneous_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.RigidSpace X] [TopologicalSpace.SeparableSpace X] :
    Subsingleton X :=
  TopologyByExample.cdh_rigid_separable_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-abelian-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.closedExtension_abelian_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-alexandrov» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
  TopologyByExample.ClosedExtension.instAlexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-alexandrov-reflection» (X : Type _) [TopologicalSpace X] :
    ((AlexandrovDiscrete (TopologyByExample.ClosedExtension X)) → (AlexandrovDiscrete X)) :=
  fun h ↦ TopologyByExample.ClosedExtension.alexandrovDiscrete_iff.1 h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-baire» (X : Type _) [TopologicalSpace X] :
    ((BaireSpace (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.ClosedExtension.baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-biconnected-reflection» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.BiconnectedSpace X)) :=
  fun _ _ ↦ TopologyByExample.ClosedExtension.biconnectedSpace_of_closedExtension

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CompactSpace X) :=
  TopologyByExample.ClosedExtension.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CompactOpenHomeoGroup X) :=
  TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.ClosedExtension X)) ↔ (Countable X) :=
  TopologyByExample.ClosedExtension.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countable-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountableHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.closedExtension_countableHomeo_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countably-compact» (X : Type _) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CountablyCompactSpace X) :=
  TopologyByExample.ClosedExtension.countablyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-d-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.DSpace X) :=
  TopologyByExample.ClosedExtension.dSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.ClosedExtension X)) ↔ (Finite X) :=
  TopologyByExample.ClosedExtension.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-finite-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.closedExtension_finiteHomeo_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-finitely-many-orbits» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  TopologyByExample.HomeoGroups.closedExtension_finitelyManyOrbits_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-hfpp» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.HomeoGroups.closedExtension_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-isolated-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.ClosedExtension.hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-limit-point-compact» (X : Type _) [TopologicalSpace X] :
    ((∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
  TopologyByExample.closedExtension_limitPointCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-noetherian» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
  TopologyByExample.ClosedExtension.noetherianSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
  fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_arcConnectedSpace_of_not_totallyPathDisconnected hX h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-cdh» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.HomeoGroups.closedExtension_not_cdh

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-open-orbits» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension X)) → False) ∧ ((TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension X)) → False) :=
  ⟨TopologyByExample.HomeoGroups.closedExtension_not_openOrbits, TopologyByExample.HomeoGroups.closedExtension_not_homogeneous⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-t1» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-t2» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-rigid» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.RigidSpace X) :=
  TopologyByExample.HomeoGroups.closedExtension_rigid_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.ClosedExtension.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.ClosedExtension.secondCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-separable» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-small-cardinalities» (X : Type _) [TopologicalSpace X] :
    ((Subsingleton X) ∨ (3 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X))) ∧ ((4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X)) → (3 ≤ Cardinal.mk X)) ∧ ((3 ≤ Cardinal.mk X) → (4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.SmallCardinalities.extension (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.ClosedExtension.soberSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.ClosedExtension X)) ↔ (T0Space X) :=
  TopologyByExample.ClosedExtension.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-torsion-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.closedExtension_torsion_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (WeaklyLocallyCompactSpace X) :=
  TopologyByExample.ClosedExtension.weaklyLocallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (CompactSpace X) :=
  TopologyByExample.CofiniteRefinement.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.CofiniteRefinement X)) ↔ (Countable X) :=
  TopologyByExample.CofiniteRefinement.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-countable-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
  TopologyByExample.CofiniteRefinement.reflectCountableHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.CofiniteRefinement X)) ↔ (Finite X) :=
  TopologyByExample.CofiniteRefinement.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
  TopologyByExample.CofiniteRefinement.reflectFiniteHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement X) :=
  TopologyByExample.CofiniteRefinement.finitelyManyOrbitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-first-countable» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.CofiniteRefinement X)) → (FirstCountableTopology X)) ∧ ((Countable X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.CofiniteRefinement X))) :=
  ⟨TopologyByExample.CofiniteRefinement.reflectFirstCountableTopology, TopologyByExample.CofiniteRefinement.firstCountableTopology_of_countable⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
  TopologyByExample.CofiniteRefinement.reflectHomeomorphismFixedPointProperty

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement X) :=
  TopologyByExample.CofiniteRefinement.homogeneousSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-open-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement X) :=
  TopologyByExample.CofiniteRefinement.openOrbitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-rigid» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.RigidSpace X)) :=
  TopologyByExample.CofiniteRefinement.reflectRigidSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-second-countable» (X : Type _) [TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.CofiniteRefinement X)) → (SecondCountableTopology X)) :=
  TopologyByExample.CofiniteRefinement.reflectSecondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-subsingleton» (X : Type _) [TopologicalSpace X] :
    (Subsingleton (TopologyByExample.CofiniteRefinement X)) ↔ (Subsingleton X) :=
  TopologyByExample.CofiniteRefinement.subsingleton_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-t1» (X : Type _) [TopologicalSpace X] :
    ((T1Space (TopologyByExample.CofiniteRefinement X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
  TopologyByExample.CofiniteRefinement.reflectTorsionHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-countable-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
  TopologyByExample.seqCompactSpace_of_compactSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TotallyDisconnectedSpace X :=
  TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HomogeneousSpace X] :
    PreconnectedSpace X :=
  TopologyByExample.HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [FirstCountableTopology X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X :=
  TopologyByExample.exists_completeLinearOrder_of_compactSpace h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.TorsionHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
  TopologyByExample.HomeoGroups.finite_of_compact_metrizable_abelian_torsion_finiteOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-implies-dyadic» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
  TopologyByExample.CompactHausdorff.compact_metrizable_dyadic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.compact_metrizable_uniquelyHomogeneous_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-punctiform-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
  TopologyByExample.compact_punctiform_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t0-open-orbits-implies-t1» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T0Space X] [TopologyByExample.OpenOrbitsSpace X] :
    T1Space X :=
  TopologyByExample.t1Space_of_compact_t0_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-countable-implies-scattered» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.CompactHausdorff.compact_t2_countable_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.compact_t2_homogeneous_countableHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
  TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X : Type _) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h5

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-implies-baire» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-implies-normal» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-implies-regular» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
  TopologyByExample.realcompactSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
  TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
  TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_bihomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
  subsingleton_of_preconnected_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-path-connected» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.PolishSpaces.contractible_pathPreconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-embeds-in-w-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
  TopologyByExample.PointGames.corson_group

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
  TopologyByExample.CompactHausdorff.corsonCompact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-arc-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_countable_of_arcConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X : Type _) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrov_of_countable_baire_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-baire-open-orbits-implies-r0» (X : Type _) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_countable_baire_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [Countable X] [BaireSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.countable_baire_t1_abelian_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-chain-condition-discrete-implies-countable» (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
  TopologyByExample.countable_of_ccc_of_discreteTopology h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
  TopologyByExample.countableHomeos_of_countableEndomorphisms

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-first-countable-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [AlexandrovDiscrete X] [R0Space X] :
    Finite X :=
  TopologyByExample.HomeoGroups.finite_of_countableHomeo_alexandrov_r0

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Countable X :=
  TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-cardinality-less-than-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
  TopologyByExample.countable_cardinalityLessThanContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [Countable X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-locally-countable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.LocallyCountableSpace X :=
  TopologyByExample.LocallyCountableSpace.of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-separable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.countable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-not-discrete-not-cdh» (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
  TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-admits-compatible-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → X))) :=
  TopologyByExample.admitsTopologicalGroupStructure_power (ι := ℕ)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-bihomogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace (ℕ → X) :=
  TopologyByExample.PolishSpaces.piNat_bihomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (ℕ → X)) ↔ (CompactSpace X) :=
  TopologyByExample.compactSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.CompactOpenHomeoGroup (ℕ → X)) → (TopologyByExample.CompactOpenHomeoGroup X)) :=
  fun _ _ ↦ TopologyByExample.HomeoGroups.power_compactOpenHomeoGroup (ι := ℕ)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-completely-metrizable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-connected» (X : Type _) [TopologicalSpace X] :
    (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) :=
  TopologyByExample.preconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) :=
  ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.firstCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-hfpp-reflects» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (ℕ → X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
  TopologyByExample.power_hfpp_reflects (ι := ℕ)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-homeo-obstructions» (X : Type _) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.CountableHomeomorphismGroup (ℕ → X)) → False) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (ℕ → X)) → False) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (ℕ → X)) → False) ∧ ((TopologyByExample.UniquelyHomogeneousSpace (ℕ → X)) → False) :=
  ⟨TopologyByExample.HomeoGroups.countablePower_not_countableHomeo, TopologyByExample.HomeoGroups.countablePower_not_torsion, TopologyByExample.HomeoGroups.countablePower_not_abelian, TopologyByExample.HomeoGroups.countablePower_not_uniquelyHomogeneous⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace (ℕ → X) :=
  TopologyByExample.PolishSpaces.piNat_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((LocallyCompactSpace (ℕ → X)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((LocallyCompactSpace X) → (CompactSpace X) → (LocallyCompactSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (ℕ → X)) → (LocallyConnectedSpace X)) ∧ ((LocallyConnectedSpace (ℕ → X)) → (PreconnectedSpace X)) ∧ ((LocallyConnectedSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-metrizable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) :=
  TopologyByExample.metrizableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-nontrivial-clauses» (X : Type _) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.HasIsolatedPoint (ℕ → X)) → False) ∧ ((TopologyByExample.RigidSpace (ℕ → X)) → False) :=
  ⟨TopologyByExample.PolishSpaces.piNat_not_hasIsolatedPoint, TopologyByExample.PolishSpaces.piNat_not_rigid⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-polish-clauses» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → X))) ∧ ((TopologyByExample.FixedPointProperty (ℕ → X)) → (TopologyByExample.FixedPointProperty X)) :=
  ⟨(Classical.em (CompactSpace X)).imp id fun h ↦ TopologyByExample.PolishSpaces.piNat_nowhereLocallyCompact h, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.piNat_not_fixedPointProperty hX h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-regular» (X : Type _) [TopologicalSpace X] :
    (RegularSpace (ℕ → X)) ↔ (RegularSpace X) :=
  TopologyByExample.regularSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-scattered» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) :=
  ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.secondCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.separableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (ℕ → X)) ↔ (T0Space X) :=
  TopologyByExample.t0Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (ℕ → X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
  TopologyByExample.t2Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-totally-disconnected» (X : Type _) [TopologicalSpace X] :
    (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X) :=
  TopologyByExample.totallyDisconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-totally-separated» (X : Type _) [TopologicalSpace X] :
    (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X) :=
  TopologyByExample.totallySeparatedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.zeroDimensionalSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] [TopologicalSpace.NoetherianSpace X] [BaireSpace X] :
    Finite X :=
  TopologyByExample.finite_of_countable_of_t1_of_noetherian_of_baire

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.countable_uniquelyHomogeneous_countableHomeo

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-limit-point-compact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.limitPointCompact_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-regular-implies-baire» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-paracompact-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.CWComplexes.cw_compact_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CWComplexes.cw_compact_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.CWComplexes.cw_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-sequential» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
  TopologyByExample.CWComplexes.cw_sequential

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
  TopologyByExample.CWComplexes.cw_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.d-space-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
  TopologyByExample.t0Space_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.d-space-open-orbits-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.DSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    T1Space X :=
  TopologyByExample.t1Space_of_dSpace_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-abelian-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.discrete_abelianHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-compact-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
  finite_of_compact_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-countable-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.discrete_countableHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
  TopologyByExample.HasCofiniteTopology.of_finite_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-hfpp-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
  TopologyByExample.HomeoGroups.discrete_hfpp_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-completely-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
  TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-cw-complex» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
  TopologyByExample.CWComplexes.discrete_cwComplexSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.discrete_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-connected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-p-space» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PSpace X :=
  TopologyByExample.DiscreteTopology.pSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-slh» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.discrete_slh

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
  TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-torsion-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.discrete_torsionHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_abelian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
  TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-ccc» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.CompactHausdorff.dyadic_ccc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    CompactSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
  TopologyByExample.CompactHausdorff.dyadic_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-scattered-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
  TopologyByExample.CompactHausdorff.dyadic_scattered_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.eberlein-compact-implies-corson-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
  TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.embeddableInRealLine_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
  TopologyByExample.embeddableInRealLine_secondCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] (h2 : ¬(TopologyByExample.PunctiformSpace X)) :
    ¬(TopologyByExample.RigidSpace X) :=
  TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeds-in-w-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
  TopologyByExample.EmbedsInWGroup.completelyRegular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    LindelofSpace X :=
  TopologyByExample.lindelofSpace_of_finiteRank_countableExtent h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
  TopologyByExample.HomeoGroups.finiteHomeo_finitelyManyOrbits_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-homeo-implies-countable-homeo» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-homeo-implies-torsion-homeo» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [T1Space X] [TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.finiteHomeo_t1_openOrbits_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.finiteHomeomorphismGroup_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-alexandrov» (X : Type _) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
  Finite.toAlexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-anticompact» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.AnticompactSpace.of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact» (X : Type _) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
  Finite.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.finite_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    Countable X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable-endomorphisms» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
  TopologyByExample.countableEndomorphisms_of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-finite-homeomorphism-group» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.finite_finiteHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.finite_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.finite_hereditarilyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-second-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t0-implies-scattered» (X : Type _) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t1-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [Finite X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.CompactHausdorff.finite_t1_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Finite X :=
  TopologyByExample.HomeoGroups.finitelyManyOrbits_rigid_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.firstCountable_t0_admitsGroup_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] [TopologyByExample.EmbeddableInRealLine X] :
    CompactSpace X :=
  TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
  TopologyByExample.PolishSpaces.fixedPointProperty_preconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-hfpp» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
  TopologyByExample.HomeoGroups.fixedPointProperty_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-cofinite-topology-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.HasCofiniteTopology.homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-cofinite-topology-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
  TopologyByExample.HasCofiniteTopology.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-focal-point-homogeneous-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
  TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
  TopologyByExample.arcConnectedSpace_of_t2_pathPreconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-ultraconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.homogeneous_abelian_uniquelyHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HomogeneousSpace X] [RegularSpace X] [BaireSpace X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
  TopologyByExample.PolishSpaces.homogeneous_cdh_not_punctiform_locallyConnected h7

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-countable-homeo-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Countable X :=
  TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-finite-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.homogeneous_finiteHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
  TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-implies-open-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
  TopologyByExample.HomeoGroups.homogeneous_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
  TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-rigid-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.homogeneous_rigid_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-scattered-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PolishSpaces.homogeneous_scattered_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.finite_of_totallySeparated_countableHomeo

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.stronglyTwoHomogeneous_of_totallySeparated

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.CompactOpenHomeoGroup X) :=
  TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
  TopologyByExample.extremallyDisconnected_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-isolated-point-implies-baire» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    BaireSpace X :=
  TopologyByExample.SpecializationContractions.hyperconnected_isolated_baire

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-isolated-point-implies-separable» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.separableSpace_of_preirreducibleSpace_of_hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_hyperconnected_t1_sober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-t2-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-compact» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_indiscreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-noetherian» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
  TopologyByExample.indiscrete_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-second-countable» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-t0-implies-subsingleton» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
  subsingleton_iff_indiscreteTopology.2 inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.isolated-point-implies-second-category» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
  TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
  TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.limit-point-compact-implies-countable-extent» (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.countableExtent_of_limitPointCompact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-compact-implies-compact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  LindelofSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  TopologyByExample.WeaklyLindelofSpace.of_lindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-metrizable-implies-separable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-ccc-implies-first-countable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-t2» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
  TopologyByExample.t2Space_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_cardinalityLessThanContinuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-path-connected-implies-locally-connected» (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-regular» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-t2» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
  TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-compact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-kc-implies-finite» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.KCSpace X] :
    Finite X :=
  TopologyByExample.finite_of_noetherian_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-scattered-implies-finite» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.ScatteredSpace X] :
    Finite X :=
  TopologyByExample.NoetherianValues.finite_of_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-contractible» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    ContractibleSpace X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasDispersionPoint X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  TopologyByExample.not_nowhere_of_weaklyLocallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-implies-pseudonormal» (X : Type _) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
  TopologyByExample.PseudonormalSpace.of_normal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.not_separable_countableDenseHomogeneous h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X : Type _) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
  TopologyByExample.finite_of_not_t1_biconnected_not_dispersion h1 h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (OnePoint X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.onePointExtension X).abelian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-almost-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology X) → (Finite X) ∨ (TopologyByExample.AlmostDiscreteSpace (OnePoint X))) :=
  fun hd ↦ or_iff_not_imp_left.mpr (TopologyByExample.OnePointActions.almostDiscrete hd)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (CompactSpace X) ∨ (PreconnectedSpace (OnePoint X))) :=
  fun _ ↦ TopologyByExample.compactSpace_or_preconnectedSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (OnePoint X)) ↔ (Countable X) :=
  TopologyByExample.countable_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (OnePoint X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.onePointExtension X).countableGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (OnePoint X)) ↔ (Finite X) :=
  TopologyByExample.OnePoint.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (OnePoint X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
  TopologyByExample.onePoint_finiteRank_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-finite-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (OnePoint X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.onePointExtension X).finiteGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (OnePoint X) :=
  TopologyByExample.OnePointActions.finiteOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-first-countable-orbits» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology X) → (FirstCountableTopology (OnePoint X)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint X))) ∧ ((FirstCountableTopology X) → (TopologyByExample.OpenOrbitsSpace (OnePoint X)) → (FirstCountableTopology (OnePoint X))) :=
  ⟨fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.onePoint_hfpp, fun _ h ↦ by_contra fun hn ↦ TopologyByExample.onePoint_not_openOrbits hn h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (OnePoint X)) → (CompactSpace X)) :=
  fun h ↦ by_contra fun hc ↦ TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace hc h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-first-countable» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (FirstCountableTopology (OnePoint X)) → (LindelofSpace X)) :=
  fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (OnePoint X)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-polish-clauses» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.NowhereLocallyCompactSpace (OnePoint X)) → False) ∧ ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (OnePoint X))) ∧ ((TopologyByExample.CountableDimensionalSpace X) → (TopologyByExample.CountableDimensionalSpace (OnePoint X))) ∧ ((DiscreteTopology X) → (Countable X) → (TopologyByExample.EmbeddableInRealLine (OnePoint X))) :=
  ⟨TopologyByExample.PolishSpaces.onePoint_not_nowhereLocallyCompact, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_hasCountableDispersionSet, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_countableDimensional, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_discrete_countable⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-rigid» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (OnePoint X)) → (TopologyByExample.RigidSpace X)) :=
  (TopologyByExample.HomeoGroups.onePointExtension X).rigid

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.scatteredSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (OnePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.separableSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (OnePoint X)) ↔ (T0Space X) :=
  TopologyByExample.t0Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t2» (X : Type _) [TopologicalSpace X] :
    ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))) :=
  ⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (OnePoint X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
  (TopologyByExample.HomeoGroups.onePointExtension X).torsion

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-path-disconnected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
  fun _ ↦ TopologyByExample.totallyPathDisconnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-separated» (X : Type _) [TopologicalSpace X] :
    ((TotallySeparatedSpace (OnePoint X)) → (TotallySeparatedSpace X)) :=
  fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-abelian-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.openExtension_abelian_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-biconnected-reflection» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.BiconnectedSpace X)) :=
  fun _ _ ↦ TopologyByExample.OpenExtension.biconnectedSpace_of_openExtension

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.instCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CompactOpenHomeoGroup X) :=
  TopologyByExample.HomeoGroups.openExtension_compactOpenHomeoGroup_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.OpenExtension X)) ↔ (Countable X) :=
  TopologyByExample.OpenExtension.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countable-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountableHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.openExtension_countableHomeo_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-d-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.DSpace X) :=
  TopologyByExample.OpenExtension.dSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-discrete-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension X))) :=
  fun h ↦ let _ := h; TopologyByExample.HomeoGroups.openExtension_compactOpenHomeoGroup_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.OpenExtension X)) ↔ (Finite X) :=
  TopologyByExample.OpenExtension.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-finite-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.openExtension_finiteHomeo_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-finitely-many-orbits» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  TopologyByExample.HomeoGroups.openExtension_finitelyManyOrbits_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-has-focal-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasFocalPoint (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.hasFocalPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-has-isolated-point» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    (TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HasIsolatedPoint X) :=
  TopologyByExample.OpenExtension.isolated_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-hereditarily-paracompact-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
  fun _ ↦ TopologyByExample.OpenExtension.paracompact_reflect

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-hfpp» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.HomeoGroups.openExtension_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.LocallyArcConnectedSpace X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension X))) :=
  ⟨fun hX hA ↦ TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff.mpr ⟨hX, hA⟩,
 fun h ↦ (TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff.mp h).1,
 fun h ↦ (TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-connected» (X : Type _) [TopologicalSpace X] :
    (LocallyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyConnectedSpace X) :=
  TopologyByExample.OpenExtension.locallyConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    (LocallyPathConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyPathConnectedSpace X) :=
  TopologyByExample.OpenExtension.locallyPathConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-noetherian» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
  TopologyByExample.OpenExtension.noetherianSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-cdh» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension X)) → False) :=
  fun hs h ↦ by let _ := hs; exact TopologyByExample.HomeoGroups.openExtension_not_cdh h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-completely-regular» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_completelyRegularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-discrete» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((DiscreteTopology (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-metrizable» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-open-orbits» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension X)) → False) ∧ ((TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension X)) → False) :=
  ⟨TopologyByExample.HomeoGroups.openExtension_not_openOrbits, TopologyByExample.HomeoGroups.openExtension_not_homogeneous⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-t1» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-t2» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-totally-separated» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_totallySeparatedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-rigid» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.RigidSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.RigidSpace X) :=
  TopologyByExample.HomeoGroups.openExtension_rigid_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.OpenExtension.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.OpenExtension X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.OpenExtension.secondCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.OpenExtension.separableSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.OpenExtension.soberSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.OpenExtension X)) ↔ (T0Space X) :=
  TopologyByExample.OpenExtension.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-torsion-homeo» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  TopologyByExample.HomeoGroups.openExtension_torsion_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.CompactOpenHomeoGroup X] :
    R0Space X :=
  TopologyByExample.r0Space_of_openOrbits_abelian_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.openOrbits_compact_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-orbits-connected-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [PreconnectedSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-orbits-rigid-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
  TopologyByExample.HomeoGroups.openOrbits_rigid_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-orbits-torsion-implies-r0» (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    R0Space X :=
  TopologyByExample.r0Space_of_openOrbits_torsion

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.openOrbits_zeroDimensional_slh

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-sets-meet-locally-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-t1-implies-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.anticompactSpace_of_pSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-hyperconnected-implies-compact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_paracompact_hyperconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-completely-normal» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-abelian-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-admits-topological-group-structure» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.AdmitsTopologicalGroupStructure Y] :
    TopologyByExample.AdmitsTopologicalGroupStructure (X × Y) :=
  TopologyByExample.PolishSpaces.prod_admitsTopologicalGroupStructure

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-anticompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.AnticompactSpace (X × Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) :=
  TopologyByExample.Factors.Product.anti_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-anticompact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AnticompactSpace X] [TopologyByExample.AnticompactSpace Y] :
    TopologyByExample.AnticompactSpace (X × Y) :=
  TopologyByExample.Factors.Product.anti

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-baire-transfers» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((BaireSpace (X × Y)) → (BaireSpace X)) ∧ ((BaireSpace (X × Y)) → (BaireSpace Y)) ∧ ((BaireSpace X) → (Finite Y) → (BaireSpace (X × Y))) ∧ ((Finite X) → (BaireSpace Y) → (BaireSpace (X × Y))) ∧ ((BaireSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.WellFilteredSpace Y) → (BaireSpace (X × Y))) :=
  ⟨fun h ↦ @TopologyByExample.baireSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.baireSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_left X Y _ _ h₁ h₂, fun h₁ h₂ h₃ ↦ @TopologyByExample.baireSpace_prod_of_locallyCompact_wellFiltered X Y _ _ h₁ h₂ h₃⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-bihomogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.BihomogeneousSpace Y] :
    TopologyByExample.BihomogeneousSpace (X × Y) :=
  TopologyByExample.PolishSpaces.prod_bihomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] :
    CompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact-open-homeo-group-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((T2Space X) → (T2Space Y) → (TopologyByExample.CompactOpenHomeoGroup (X × Y)) → (TopologyByExample.CompactOpenHomeoGroup X)) :=
  fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact-open-homeo-group-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((T2Space X) → (T2Space Y) → (TopologyByExample.CompactOpenHomeoGroup (X × Y)) → (TopologyByExample.CompactOpenHomeoGroup Y)) :=
  fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (X × Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
  TopologyByExample.isCompletelyMetrizableSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-metrizable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace Y] :
    TopologicalSpace.IsCompletelyMetrizableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompletelyRegularSpace (X × Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
  TopologyByExample.completelyRegularSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-regular.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompletelyRegularSpace X] [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y) :=
  TopologyByExample.preconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y] :
    PreconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Countable (X × Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Countable X] [Countable Y] :
    Countable (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup X)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-discrete-cdh» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.CountableDenseHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y))) :=
  ⟨fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_discrete_cdh, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_cdh_discrete⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-discrete-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology X)) :=
  fun _ ↦ TopologyByExample.discreteTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-discrete-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology Y)) :=
  fun _ ↦ TopologyByExample.discreteTopology_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Finite (X × Y)) ↔ (Finite X) ∧ (Finite Y) :=
  TopologyByExample.finite_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Finite X] [Finite Y] :
    Finite (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite-cantor-bendixson-rank» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (X × Y)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.FiniteCantorBendixsonRankSpace Y) :=
  TopologyByExample.product_finiteRank_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.FiniteHomeomorphismGroup (X × Y)) → (TopologyByExample.FiniteHomeomorphismGroup X)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (X × Y)) → (TopologyByExample.FiniteHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_finiteHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_finiteHomeo_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finitely-many-orbits» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.FinitelyManyOrbitsSpace Y] :
    TopologyByExample.FinitelyManyOrbitsSpace (X × Y) :=
  TopologyByExample.HomeoGroups.prod_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-has-isolated-point» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HasIsolatedPoint (X × Y)) ↔ (TopologyByExample.HasIsolatedPoint X) ∧ (TopologyByExample.HasIsolatedPoint Y) :=
  TopologyByExample.PolishSpaces.prod_hasIsolatedPoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-hfpp-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (X × Y)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) ∧ ((TopologyByExample.HomeomorphismFixedPointProperty (X × Y)) → (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomogeneousSpace Y] :
    TopologyByExample.HomogeneousSpace (X × Y) :=
  TopologyByExample.PolishSpaces.prod_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyConnectedSpace (X × Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
  TopologyByExample.metrizableSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-metrizable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y] :
    TopologicalSpace.MetrizableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-not-uniquely-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HomogeneousSpace X) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace X)) ∧ ((TopologyByExample.HomogeneousSpace Y) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace Y)) :=
  ⟨fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_left (Y := Y) hnu hr, fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_right (X := X) hnu hr⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-open-orbits» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.OpenOrbitsSpace Y] :
    TopologyByExample.OpenOrbitsSpace (X × Y) :=
  TopologyByExample.HomeoGroups.prod_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.PathPreconnectedSpace (X × Y)) ↔ (TopologyByExample.PathPreconnectedSpace X) ∧ (TopologyByExample.PathPreconnectedSpace Y) :=
  TopologyByExample.pathPreconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-path-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.PathPreconnectedSpace Y] :
    TopologyByExample.PathPreconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-punctiform-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PunctiformSpace (X × Y)) → (TopologyByExample.PunctiformSpace X)) ∧ ((TopologyByExample.PunctiformSpace (X × Y)) → (TopologyByExample.PunctiformSpace Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_punctiform_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_punctiform_of_right hY h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
  TopologyByExample.regularSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] :
    RegularSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-rigid-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.RigidSpace (X × Y)) → (TopologyByExample.RigidSpace X)) ∧ ((TopologyByExample.RigidSpace (X × Y)) → (TopologyByExample.RigidSpace Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_right hY h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.ScatteredSpace (X × Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
  TopologyByExample.scatteredSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-scattered.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.ScatteredSpace X] [TopologyByExample.ScatteredSpace Y] :
    TopologyByExample.ScatteredSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] :
    SecondCountableTopology (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.SeparableSpace Y] :
    TopologicalSpace.SeparableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace X)) :=
  fun _ ↦ TopologyByExample.separableSpace_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace Y)) :=
  fun _ ↦ TopologyByExample.separableSpace_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-slh-discrete» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.StronglyLocallyHomogeneousSpace Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.StronglyLocallyHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) :=
  ⟨fun hd hs ↦ by let _ := hd; let _ := hs; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_left, fun hs hd ↦ by let _ := hs; let _ := hd; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_right⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
  TopologyByExample.t0Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t0.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y] :
    T0Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] :
    T1Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] :
    T2Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-torsion-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
  TopologyByExample.totallyDisconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-disconnected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-path-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X × Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
  TopologyByExample.totallyPathDisconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-path-disconnected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace Y] :
    TopologyByExample.TotallyPathDisconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-separated» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallySeparatedSpace (X × Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
  TopologyByExample.totallySeparatedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-separated.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.punctiform-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.r0-t0-implies-t1» (X : Type _) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.r1-t0-implies-t2» (X : Type _) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
  TopologyByExample.t2_of_r1_t0

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-implies-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-r0» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-r1» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.regular_scattered_countableHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.regular_scattered_torsion_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-t0-sigma-locally-finite-base-implies-metrizable» (X : Type _) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rigid-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rigid-implies-finite-homeomorphism-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rigid-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    T0Space X :=
  TopologyByExample.rigid_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  TopologyByExample.HomeoGroups.rigid_not_hfpp_not_admitsGroup h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    Subsingleton X :=
  TopologyByExample.HomeoGroups.rigid_not_hfpp_subsingleton h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.scattered_anticompact_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-baire» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-open-orbits-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_scattered_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [RegularSpace X] [FrechetUrysohnSpace X] [TopologyByExample.CompactOpenHomeoGroup X] :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.HomeoGroups.weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-second-countable-implies-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
  TopologyByExample.PolishSpaces.scattered_secondCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.scattered_t1_abelian_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.scattered_t1_finiteHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-rigid-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PolishSpaces.scattered_t1_rigid_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.scattered_t1_rigid_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-cdh-implies-open-orbits» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
  TopologyByExample.OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-first-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.EmbeddableInRealLine X :=
  TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-cdh-abelian-implies-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Countable X :=
  TopologyByExample.HomeoGroups.separable_cdh_abelian_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-cdh-implies-t0» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
  TopologyByExample.separable_cdh_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.separable_cdh_uniquelyHomogeneous_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_separableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-metrizable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-regular-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [RegularSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
  TopologyByExample.SequentiallyDiscreteSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
  TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
  TopologyByExample.RadialMore.connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.slh-abelian-t0-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [T0Space X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.slh_abelian_t0_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.slh-implies-open-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
  TopologyByExample.HomeoGroups.slh_openOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [T1Space X] [PreconnectedSpace X] (h4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X)) :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [T0Space X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.slh_uniquelyHomogeneous_t0_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_soberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [T0Space X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    TotallySeparatedSpace X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.PathPreconnectedSpace X)) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_pathPreconnected_totallyPathDisconnected h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-locally-homogeneous-totally-separated-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TotallySeparatedSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.HomeoGroups.slh_totallySeparated_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-hfpp-implies-admits-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
  TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-biconnected» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-discrete» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-finite» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-open-orbits» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.OpenOrbitsSpace X :=
  TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-abelian-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_abelian_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-abelian-summand-compact-open» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
  fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
  fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-abelian-summand-not-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
  fun hc ha h0 ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := ha; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn) h0

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-abelian-summand-torsion-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
  fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact-open-homeo-group-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)) → (TopologyByExample.CompactOpenHomeoGroup X)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)) → (TopologyByExample.CompactOpenHomeoGroup Y)) :=
  ⟨fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_left (X := X) (Y := Y)), fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_right (X := X) (Y := Y))⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-completely-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyRegularSpace (X ⊕ Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
  TopologyByExample.completelyRegularSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-connected-td-symmetry» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
  ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_connected_nontrivial_totallyDisconnected.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_connected_nontrivial_totallyDisconnected⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Countable (X ⊕ Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-cdh-discrete» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (Countable X) → (DiscreteTopology X)) ∧ ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (Countable Y) → (DiscreteTopology Y)) :=
  ⟨fun _ _ _ ↦ (TopologyByExample.CdhOrbits.sum_discrete (Y := X) (Z := Y)).1, fun _ _ _ ↦ (TopologyByExample.CdhOrbits.sum_discrete (Y := X) (Z := Y)).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-dense-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.CountableDenseHomogeneousSpace Y] :
    TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y) :=
  TopologyByExample.PolishSpaces.sum_countableDenseHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.CountableHomeomorphismGroup X)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.CountableHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_countableHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_countableHomeo_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-crowded-discrete-symmetry» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((DiscreteTopology Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.RigidSpace (X ⊕ Y))) :=
  ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete hX).1 h4).1, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete hX).1 h4).2, fun h1 h2 h3 ↦ by let := h1; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_rigid_iff_of_noIsolatedPoint_discrete hX).2 ⟨h2, h3⟩)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-abelian-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
  fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-compact-open» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
  fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-countable-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
  fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-finite-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
  fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-finitely-many-orbits-left» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.FinitelyManyOrbitsSpace X)) :=
  fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-finitely-many-orbits-right» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
  fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-hfpp-left» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
  fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-hfpp-right» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
  fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-ctd-torsion-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
  fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-discrete» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology (X ⊕ Y)) ↔ (DiscreteTopology X) ∧ (DiscreteTopology Y) :=
  TopologyByExample.discreteTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-discrete-crowded-symmetry» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((DiscreteTopology X) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (DiscreteTopology Y)) ∧ ((TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (DiscreteTopology X)) :=
  ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint hY).1 h4).1, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint hY).1 h4).2, fun h1 h2 h3 ↦ by let := h1; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_rigid_iff_of_discrete_noIsolatedPoint hY).2 ⟨h2, h3⟩), fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_hasIsolatedPoint_not_discrete hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_discrete_hasIsolatedPoint hX h2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-abelian-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-compact-open» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-countable-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-finite-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-finitely-many-orbits-right» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
  fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno)).2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-hfpp-left» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
  fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-hfpp-right» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
  fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dn-torsion-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-extremally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ExtremallyDisconnected (X ⊕ Y)) ↔ (ExtremallyDisconnected X) ∧ (ExtremallyDisconnected Y) :=
  TopologyByExample.extremallyDisconnected_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-finite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Finite (X ⊕ Y)) ↔ (Finite X) ∧ (Finite Y) :=
  TopologyByExample.CompactHausdorff.sum_finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-finite-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.FiniteHomeomorphismGroup X)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.FiniteHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_finiteHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_finiteHomeo_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-finitely-many-orbits» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.FinitelyManyOrbitsSpace Y] :
    TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y) :=
  TopologyByExample.HomeoGroups.sum_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (FirstCountableTopology (X ⊕ Y)) ↔ (FirstCountableTopology X) ∧ (FirstCountableTopology Y) :=
  TopologyByExample.firstCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-has-isolated-point-clauses» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasIsolatedPoint Y)) :=
  ⟨fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inl h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inr h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.1 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-hfpp-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y)) → (TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
  fun h ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)) Or.inl fun h1 ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty Y)) Or.inr fun h2 ↦ False.elim (TopologyByExample.HomeoGroups.sum_not_hfpp_of_both h1 h2 h)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-hyperconnected-summands» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-lc-nlc-symmetry» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
  ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_locallyCompact_nowhereLocallyCompact.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_locallyCompact_nowhereLocallyCompact.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_locallyCompact_nowhereLocallyCompact.2 ⟨h3, h4⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyCompactSpace (X ⊕ Y)) ↔ (LocallyCompactSpace X) ∧ (LocallyCompactSpace Y) :=
  TopologyByExample.locallyCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyConnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyConnectedSpace Y)) ∧ ((LocallyConnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyConnectedSpace X)) :=
  ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyConnected_not_locallyConnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyConnected_locallyConnected hX h2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.MetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
  TopologyByExample.metrizableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-mismatch-not-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyCompactSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace Y)) ∧ ((LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace X)) ∧ ((TotallyDisconnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace Y)) ∧ ((TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace X)) :=
  ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_not_locallyCompact hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyCompact_locallyCompact hX h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_not_totallyDisconnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_totallyDisconnected_totallyDisconnected hX h2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-abelian-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-compact-open» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-countable-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-finite-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-finitely-many-orbits-left» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X)) :=
  fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).1)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-hfpp-left» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
  fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-hfpp-right» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
  fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-nd-torsion-homeo» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
  fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-cdh-scattered-not-discrete» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (DiscreteTopology X)) ∧ ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.ScatteredSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (DiscreteTopology Y)) :=
  ⟨fun h1 h2 hsc hcdh ↦ by let := h1; let := h2; let := hsc; exact Classical.byContradiction fun hnd ↦ TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left (X := X) (Y := Y) hnd hcdh, fun h1 h2 hsc hcdh ↦ by let := h1; let := h2; let := hsc; exact Classical.byContradiction fun hnd ↦ TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_right (X := X) (Y := Y) hnd hcdh⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_preconnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-rigid-clauses» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.RigidSpace (X ⊕ Y)) → (TopologyByExample.RigidSpace X)) ∧ ((TopologyByExample.RigidSpace (X ⊕ Y)) → (TopologyByExample.RigidSpace Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_right hY h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-open-orbits» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) ↔ (TopologyByExample.OpenOrbitsSpace X) ∧ (TopologyByExample.OpenOrbitsSpace Y) :=
  TopologyByExample.OpenProblemTheorems.openOrbitsSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
  TopologyByExample.scatteredSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
  TopologyByExample.secondCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.SeparableSpace (X ⊕ Y)) ↔ (TopologicalSpace.SeparableSpace X) ∧ (TopologicalSpace.SeparableSpace Y) :=
  TopologicalSpace.separableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-strongly-locally-homogeneous» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.StronglyLocallyHomogeneousSpace (X ⊕ Y)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Y) :=
  TopologyByExample.HomeoGroups.sum_slh_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T0Space (X ⊕ Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
  TopologyByExample.t0Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-td-connected-symmetry» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nontrivial Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
  ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_totallyDisconnected_connected_nontrivial.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_connected_nontrivial⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-torsion-homeo-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_torsion_reflects (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-totally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallyDisconnectedSpace (X ⊕ Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
  TopologyByExample.totallyDisconnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-totally-separated» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallySeparatedSpace (X ⊕ Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
  TopologyByExample.totallySeparatedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-admits-group-implies-t2» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    T2Space X :=
  TopologyByExample.HomeoGroups.t0_admitsGroup_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
  TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-bihomogeneous-implies-t1» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.BihomogeneousSpace X] :
    T1Space X :=
  TopologyByExample.t0_bihomogeneous_t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X : Type _) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-regular-implies-urysohn» (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
  TopologyByExample.t25Space_of_t0Space_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-d-space» (X : Type _) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-t0» (X : Type _) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
  TopologyByExample.countablyCompactSpace_of_limitPointCompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-pseudonormal-implies-regular» (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
  TopologyByExample.PseudonormalSpace.regular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-closed-retracts» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
  TopologyByExample.closedRetracts_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-sober» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-t1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-weakly-locally-compact-implies-regular» (X : Type _) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-punctiform» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
  TopologyByExample.PolishSpaces.totallyDisconnected_punctiform

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.TotallyPathDisconnectedSpace.subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-t2» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-limit-point-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.limitPointCompact_of_ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-r0-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.compactOpenHomeoGroup_of_unique_group

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.uniquelyHomogeneous_bihomogeneous_abelian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
  TopologyByExample.HomeoGroups.uniquelyHomogeneous_hfpp_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.HomeoGroups.uniquelyHomogeneous_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.urysohn-implies-t2» (X : Type _) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.well-filtered-t0-implies-d-space» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PolishSpaces.zeroDimensional_polish_rigid_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-completely-regular» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-polish-countable-homeo-implies-finite» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
  TopologyByExample.HomeoGroups.polish_zeroDim_countableHomeo_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
  inferInstance

end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
