/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.AntipodalSequences
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.Presentation.Cells
import TopologyByExample.Spaces.Presentation.ConeHomology
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWLefschetz
import TopologyByExample.Theorems.CWTorus
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ComponentHomology
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.AsphericalCW
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalOrderCover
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathClasses
import TopologyByExample.Theorems.PiOrdered
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.StronglyConnectedHomology
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WeakSphere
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition at each coordinate of the ordered study. -/
def studyProperty (X : Type u) [TopologicalSpace X] (i : Fin 19) : Prop := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then (ContractibleSpace X) else (SimplyConnectedSpace X)) else (if i.val < 3 then (TopologyByExample.AbelianFundamentalGroupSpace X) else (TopologyByExample.FiniteFundamentalGroupSpace X))) else (if i.val < 6 then (if i.val < 5 then (TopologyByExample.TorsionFreeFundamentalGroupSpace X) else (TopologyByExample.AsphericalSpace X)) else (if i.val < 7 then (TopologyByExample.AdmitsHSpaceStructure X) else (if i.val < 8 then (TopologyByExample.AcyclicSpace X) else (TopologyByExample.RationallyAcyclicSpace X))))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then (TopologyByExample.TrivialFirstHomologySpace X) else (TopologyByExample.TorsionFreeHomologySpace X)) else (if i.val < 12 then (TopologyByExample.EulerCharacteristicZeroSpace X) else (if i.val < 13 then (TopologyByExample.FixedPointProperty X) else (Subsingleton X)))) else (if i.val < 16 then (if i.val < 15 then (TopologyByExample.DimAtMostOneSpace X) else (TopologyByExample.HomogeneousSpace X)) else (if i.val < 17 then (TopologyByExample.AdmitsTopologicalGroupStructure X) else (if i.val < 18 then (TopologyByExample.FinitelyManyOrbitsSpace X) else (TopologyByExample.HomeomorphismFixedPointProperty X))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the ordered study properties on a topological space. -/
noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin 19 → Bool := fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The ambient hypotheses assumed for every space in this study. -/
def ambient (X : Type u) [TopologicalSpace X] : Prop := (TopologyByExample.CWComplexSpace X) ∧ (PreconnectedSpace X) ∧ (CompactSpace X)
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
theorem mk_realises {X : Type u} [TopologicalSpace X] (w : Nat) (h0 : @decide (ContractibleSpace X) (Classical.propDecidable _) = w.testBit 0) (h1 : @decide (SimplyConnectedSpace X) (Classical.propDecidable _) = w.testBit 1) (h2 : @decide (TopologyByExample.AbelianFundamentalGroupSpace X) (Classical.propDecidable _) = w.testBit 2) (h3 : @decide (TopologyByExample.FiniteFundamentalGroupSpace X) (Classical.propDecidable _) = w.testBit 3) (h4 : @decide (TopologyByExample.TorsionFreeFundamentalGroupSpace X) (Classical.propDecidable _) = w.testBit 4) (h5 : @decide (TopologyByExample.AsphericalSpace X) (Classical.propDecidable _) = w.testBit 5) (h6 : @decide (TopologyByExample.AdmitsHSpaceStructure X) (Classical.propDecidable _) = w.testBit 6) (h7 : @decide (TopologyByExample.AcyclicSpace X) (Classical.propDecidable _) = w.testBit 7) (h8 : @decide (TopologyByExample.RationallyAcyclicSpace X) (Classical.propDecidable _) = w.testBit 8) (h9 : @decide (TopologyByExample.TrivialFirstHomologySpace X) (Classical.propDecidable _) = w.testBit 9) (h10 : @decide (TopologyByExample.TorsionFreeHomologySpace X) (Classical.propDecidable _) = w.testBit 10) (h11 : @decide (TopologyByExample.EulerCharacteristicZeroSpace X) (Classical.propDecidable _) = w.testBit 11) (h12 : @decide (TopologyByExample.FixedPointProperty X) (Classical.propDecidable _) = w.testBit 12) (h13 : @decide (Subsingleton X) (Classical.propDecidable _) = w.testBit 13) (h14 : @decide (TopologyByExample.DimAtMostOneSpace X) (Classical.propDecidable _) = w.testBit 14) (h15 : @decide (TopologyByExample.HomogeneousSpace X) (Classical.propDecidable _) = w.testBit 15) (h16 : @decide (TopologyByExample.AdmitsTopologicalGroupStructure X) (Classical.propDecidable _) = w.testBit 16) (h17 : @decide (TopologyByExample.FinitelyManyOrbitsSpace X) (Classical.propDecidable _) = w.testBit 17) (h18 : @decide (TopologyByExample.HomeomorphismFixedPointProperty X) (Classical.propDecidable _) = w.testBit 18) :
    studyRow X = (fun i : Fin 19 ↦ w.testBit i.val) := by
  funext i
  fin_cases i <;> assumption
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2ONNXVYZFURY (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5WFBFOOQH3TN (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMWKKQGY7A2YT (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicY4TS5ZRCONYK (P1 P2 : Prop) : (P1) → (P1) → (((P2) ↔ (P1) ∧ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic42THJ6MRAORO (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2LID34P6SCUI (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOVQ5B3QYRHE2 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic27A7SAUGIGCQ (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2A4QOZ2YRGUV (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAHLBXSEGHYIE (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ3UQKDYSAYKN (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBTI3WTX5LYSO (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFMFBO3QBI4TO (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHSOW4744KAQM (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicV5NG7MQCDZND (P1 P2 P3 : Prop) : (P1) → (P1) → (P3) → ((((P1) → (P1) → (P3) → (P2)) ∧ ((P1) → (P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCL3SPW3JONZP (P1 P2 P3 : Prop) : (P1) → (P2) → ((((P1) → (P2) → (P3)) ∧ ((P1) → (P3) → (P2)) ∧ ((P1) → (P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDQ53D6FEWALC (P1 P2 P3 : Prop) : (P1) → (P3) → (((P2) ↔ (P1) ∧ (P3))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicB6XQEAJICZUX (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFNLW2CJ4MOD3 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((((P1) → (P2) → (P3)) ∧ ((P1) → (P3) → (P2)) ∧ ((P1) → (P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZZGHTQPGM6GV (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4VMYNYUZUSO5 (P1 P2 P3 : Prop) : (P2) → (P1) → (((P3) ↔ (P2) ∧ (P1))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIRMZMUXRMMDI (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEZ2KJRZJYXM4 (P1 P2 P3 : Prop) : (P2) → (P3) → (((P1) ↔ (P2) ∧ (P3))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNA4FZDH3CX7X (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPO62FX7M2V75 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJGRAGTVXNH3F (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)) ∧ ((P3) → (P2) → (P1)) ∧ ((P3) → (P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicILAKSUV5ZV37 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ5QG5UVBVFQI (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4UB2S7LKD7V7 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7P4VMALEVM6E (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFEAQZA76HAL6 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT6Q6UI2ZKA6R (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNDFIW4KYMVYV (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGLM7WZDV2DA5 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOPB6HJ3EFHA4 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P3) → (P2)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5AHXCUDKUIYD (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7WTFSRG6QWBW (P1 P2 P3 : Prop) : (¬(P1)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNACS6WE5I6RT (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYVBQRYXDBRBZ (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCWHGSQWQXRQ7 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6X4LPGK4BAIJ (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEORSNBC7IGRK (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLPSBYM6D73SM (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAQEP42RROULG (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJWH3GYU5KA63 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P1)) ∧ ((P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6LDRQV7FJAA5 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOANGXDX5MQHV (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEQZXJHKU5NX6 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P3) → ((P2) → (P1) → (P3) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHKH22KNUGCMR (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P4) → ((P2) → (P1) → (P4) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMRIYWJYDYRXC (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P3)) → ((P2) → (P1) → (P4) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEE4JCWCB7VBZ (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P4)) → ((P2) → (P1) → (P3) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6OOMF226FIUI (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (P1) → ((P2) → (P3) → (P1) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSGO4Y4KIK3P4 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P4)) → ((P2) → (P3) → (P1) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicRHSWXM3IPVYI (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P3)) → ((P2) → (P1) → (P4) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7TZYYRTXJ2KD (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (P2) → ((P3) → (P1) → (P2) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDV2UOA6B2ALK (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (P2) → ((P1) → (P3) → (P4) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAOTHPQLZEUFV (P1 P2 P3 P4 P5 : Prop) : (P1) → (P3) → (P4) → ((((P1) → (P3) → (P4) → (P2)) ∧ ((P1) → (P3) → (P5) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKYDVF47OZCWH (P1 P2 P3 P4 P5 : Prop) : (P1) → (P3) → (P5) → ((((P1) → (P3) → (P4) → (P2)) ∧ ((P1) → (P3) → (P5) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7DAQD2SPIM6P (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → ((((P2) → (P1) → (P5) → (P3)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJXWDVQTSGLB3 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P3) → ((((P2) → (P3) → (P4)) ∧ ((P2) → (P4) → (P3)) ∧ ((P1) → (P5) → (P4)) ∧ ((P1) → (P4) → (P5)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBFMJ4MU7PTHM (P1 P2 P3 P4 P5 : Prop) : (P2) → (P3) → (P4) → ((((P2) → (P3) → (P4) → (P1)) ∧ ((P2) → (P3) → (P5) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2GVN6KGNMK5H (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → ((((P2) → (P4) → (P3)) ∧ ((P2) → (P3) → (P4)) ∧ ((P1) → (P5) → (P3)) ∧ ((P1) → (P3) → (P5)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6LHP7PKPFHG5 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P3)) → ((((P2) → (P3) → (P4)) ∧ ((P2) → (P4) → (P3)) ∧ ((P1) → (P5) → (P4)) ∧ ((P1) → (P4) → (P5)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZGOUBNFD4GNO (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P4)) → ((((P2) → (P4) → (P3)) ∧ ((P2) → (P3) → (P4)) ∧ ((P1) → (P5) → (P3)) ∧ ((P1) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZRZ2ZRSH7ZXC (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (P1) → (P4) → ((P3) → (P2) → (P1) → (P4) → (P5)) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMIM6DNLFJOFV (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (P4) → ((((P3) → (P2) → (P5) → (P1)) ∧ ((P3) → (P2) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5U6MFJBCV666 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P2) → (P5) → ((P4) → (P3) → (P2) → (P5) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicO44TQQB2FZ6L (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P2) → (¬(P1)) → ((P4) → (P3) → (P2) → (P5) → (P1)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMWNWLZLO273L (P1 P2 P3 P4 P5 P6 : Prop) : (P2) → (P1) → (P3) → (¬(P5)) → (¬(P4)) → ((P2) → (P1) → (P3) → (P6) → (¬(P5)) → (P4)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCD3XI4YM2NOY (P1 P2 P3 P4 P5 P6 : Prop) : (P3) → (P2) → (P1) → (P4) → (P5) → ((P3) → (P2) → (P1) → (P4) → (P5) → (¬(P6))) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAWY5DHRS6NP6 (P1 P2 P3 P4 P5 P6 : Prop) : (P3) → (P2) → (P1) → (¬(P5)) → (¬(P4)) → ((P3) → (P2) → (P1) → (P6) → (¬(P5)) → (P4)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYRLMSYXUPGTC (P1 P2 P3 P4 P5 P6 : Prop) : (P4) → (P1) → (P2) → (¬(P3)) → (¬(P5)) → ((P4) → (P1) → (P2) → (P6) → (¬(P3)) → (P5)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3JBFJPKGWIPC (P1 P2 P3 P4 P5 P6 : Prop) : (P4) → (P3) → (P2) → (P5) → (P6) → ((P4) → (P3) → (P2) → (P5) → (P6) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXS3YRDDCETVT (P1 P2 P3 P4 P5 P6 : Prop) : (P4) → (P3) → (P2) → (P5) → (¬(P1)) → ((P4) → (P3) → (P2) → (P5) → (P6) → (P1)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCX6NTT4M36EU (P1 P2 P3 P4 P5 P6 : Prop) : (P5) → (P3) → (P4) → (P2) → (¬(P6)) → ((P5) → (P3) → (P4) → (P2) → (P1) → (P6)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic35UMN24ZQPTI (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P3) → (P2) → (P1) → (P4) → (¬(P7)) → (¬(P5)) → ((P3) → (P2) → (P1) → (P4) → (P6) → (¬(P7)) → (P5)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3DQIMNLFX3L4 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P4) → (P2) → (P1) → (P5) → (¬(P6)) → (¬(P3)) → ((P4) → (P2) → (P1) → (P5) → (P7) → (¬(P6)) → (P3)) → (¬(P7)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic225D2DPIXW7E (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P5) → (P3) → (P4) → (P2) → (P1) → (¬(P7)) → ((P5) → (P3) → (P4) → (P2) → (P1) → (¬(P7)) → (P6)) → (P6) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicE562BXRMTQ2W (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P6) → (P3) → (P4) → (P1) → (¬(P5)) → (¬(P7)) → ((P6) → (P3) → (P4) → (P2) → (P1) → (¬(P5)) → (P7)) → (¬(P2)) := by
  classical
  tauto

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.acyclic-implies-rationally-acyclic» (X : Type _) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
  TopologyByExample.CWComplexes.acyclic_rationallyAcyclic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.acyclic-implies-torsion-free-homology» (X : Type _) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
  TopologyByExample.CWComplexes.acyclic_torsionFreeHomology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.acyclic-implies-trivial-first-homology» (X : Type _) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
  TopologyByExample.CWComplexes.acyclic_trivialFirstHomology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.acyclic-simply-connected-implies-aspherical» (X : Type _) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
  TopologyByExample.asphericalSpace_of_acyclic_simplyConnected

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
theorem «conditional_rule.admits-group-implies-h-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
  TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.FixedPointProperty X] :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup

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
theorem «conditional_rule.arc-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.aspherical-finite-torsion-free-pi1-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.ComponentHomology.not_euler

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
theorem «conditional_rule.bihomogeneous-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.PolishSpaces.bihomogeneous_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
  TopologyByExample.AsphericalCW.torsionFree

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-acyclic» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
  TopologyByExample.CWComplexes.contractible_acyclic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-aspherical» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AsphericalSpace X :=
  TopologyByExample.CWComplexes.contractible_aspherical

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
theorem «conditional_rule.contractible-implies-rationally-acyclic» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
  TopologyByExample.CWComplexes.contractible_rationallyAcyclic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-simply-connected» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    SimplyConnectedSpace X :=
  TopologyByExample.CWComplexes.contractible_simplyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
  TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-abelian-aspherical-not-contractible-implies-euler-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
  TopologyByExample.CWComplexes.cw_abelian_aspherical_eulerZero h6

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-abelian-aspherical-not-subsingleton-implies-h-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
  TopologyByExample.CWComplexes.cw_abelian_aspherical_hSpace h6

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-abelian-pi1» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-not-simply-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    ¬(SimplyConnectedSpace X) :=
  TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_not_simplyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-dim1-homogeneous-implies-euler-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
  TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_eulerZero h6

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.AsphericalSpace X :=
  TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_aspherical

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-dim1-trivial-h1-implies-contractible» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.TrivialFirstHomologySpace X] (h6 : ¬(Subsingleton X)) :
    ContractibleSpace X :=
  TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_trivialH1_contractible h6

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-connected-h-space-not-contractible-implies-euler-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] (h5 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
  TopologyByExample.CWComplexes.cw_compact_connected_hSpace_not_contractible_eulerZero h5

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-contractible-implies-h-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [ContractibleSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
  TopologyByExample.CWComplexes.cw_compact_contractible_admitsHSpaceStructure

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
theorem «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
  TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_torsionFreeHomology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty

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
theorem «conditional_rule.cw-complex-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.CWComplexes.cw_connected_pathPreconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] (h5 : ¬(Subsingleton X)) :
    SimplyConnectedSpace X :=
  TopologyByExample.CWComplexes.cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected h5

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] (h5 : ¬(Subsingleton X)) :
    SimplyConnectedSpace X :=
  TopologyByExample.CWComplexes.cw_connected_finite_torsionFree_not_subsingleton_simplyConnected h5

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
theorem «conditional_rule.discrete-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.discrete_linearlyOrderable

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
theorem «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.DimAtMostOneSpace X :=
  TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-go-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
  TopologyByExample.GeneralizedOrderedSpace.of_real_embedding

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
theorem «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.LocalHomotopy.abelian_of_finite_torsionFree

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
theorem «conditional_rule.go-space-implies-finite-fundamental-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
  TopologyByExample.LocalHomotopy.finite_of_go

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
theorem «conditional_rule.linearly-orderable-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.linearlyOrderable_abelianFundamentalGroup h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-torsion-free-fundamental-group» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
  TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-half-line-implies-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    LocallyCompactSpace X :=
  TopologyByExample.LocalModels.half_compact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-biconnected-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.BiconnectedSpace.not_eulerCharacteristicZero

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_admitsTopologicalGroupStructure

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
theorem «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.LocalHomotopy.noEulerZero_of_zeroDimensional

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
theorem «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
  TopologyByExample.LocalOrderCover.torsionFree_of_abelian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] [Nonempty X] :
    SimplyConnectedSpace X :=
  TopologyByExample.simple_of_path_abelian_h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] [Nonempty X] :
    SimplyConnectedSpace X :=
  TopologyByExample.CWComplexes.pathPreconnected_nonempty_finite_torsionFree_simplyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup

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
theorem «conditional_rule.product-abelian-fundamental-group» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.AbelianFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Y) :=
  TopologyByExample.CWComplexes.prod_abelianFundamentalGroup_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-acyclic-contractible-factor».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.AcyclicSpace X) → (TopologyByExample.AcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.AcyclicSpace Y) → (TopologyByExample.AcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) :=
  ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-acyclic-reflects».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) :=
  TopologyByExample.CWComplexes.prod_acyclic_reflect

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
theorem «conditional_rule.product-aspherical» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.AsphericalSpace (X × Y)) ↔ (TopologyByExample.AsphericalSpace X) ∧ (TopologyByExample.AsphericalSpace Y) :=
  TopologyByExample.CWComplexes.prod_aspherical_iff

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
theorem «conditional_rule.product-contractible» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ContractibleSpace (X × Y)) ↔ (ContractibleSpace X) ∧ (ContractibleSpace Y) :=
  TopologyByExample.PolishSpaces.prod_contractible_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-cw-complex-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CWComplexSpace X) → (TopologyByExample.CWComplexSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.CWComplexSpace (X × Y))) ∧ ((TopologyByExample.CWComplexSpace X) → (TopologyByExample.CWComplexSpace Y) → (LocallyCompactSpace Y) → (TopologyByExample.CWComplexSpace (X × Y))) :=
  ⟨fun hX hY hLC ↦ @TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_left _ _ _ _ hX hY hLC, fun hX hY hLC ↦ @TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_right _ _ _ _ hX hY hLC⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-dim-at-most-one-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.DimAtMostOneSpace (X × Y)) → (TopologyByExample.DimAtMostOneSpace X)) ∧ ((TopologyByExample.DimAtMostOneSpace (X × Y)) → (TopologyByExample.DimAtMostOneSpace Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_right hY h⟩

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
theorem «conditional_rule.product-euler-characteristic-zero-contractible-factor».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y)) → (TopologyByExample.EulerCharacteristicZeroSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y)) → (TopologyByExample.EulerCharacteristicZeroSpace Y)) :=
  ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite-fundamental-group» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FiniteFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.FiniteFundamentalGroupSpace X) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Y) :=
  TopologyByExample.CWComplexes.prod_finiteFundamentalGroup_iff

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
theorem «conditional_rule.product-h-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.AdmitsHSpaceStructure (X × Y)) ↔ (TopologyByExample.AdmitsHSpaceStructure X) ∧ (TopologyByExample.AdmitsHSpaceStructure Y) :=
  TopologyByExample.CWComplexes.prod_admitsHSpaceStructure_iff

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
theorem «conditional_rule.product-not-fixed-point-property-clauses» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty X)) ∧ ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_right hY h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-rationally-acyclic-contractible-factor».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)) :=
  ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-rationally-acyclic-reflects».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)) :=
  TopologyByExample.CWComplexes.prod_rationallyAcyclic_reflect

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-simply-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SimplyConnectedSpace (X × Y)) ↔ (SimplyConnectedSpace X) ∧ (SimplyConnectedSpace Y) :=
  TopologyByExample.CWComplexes.prod_simplyConnected_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-torsion-free-fundamental-group» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) :=
  TopologyByExample.CWComplexes.prod_torsionFreeFundamentalGroup_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-torsion-free-homology-contractible-factor».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.TorsionFreeHomologySpace X) → (TopologyByExample.TorsionFreeHomologySpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.TorsionFreeHomologySpace Y) → (TopologyByExample.TorsionFreeHomologySpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace Y)) :=
  ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-torsion-free-homology-reflects».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace X)) ∧ ((TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace Y)) :=
  TopologyByExample.CWComplexes.prod_torsionFreeHomology_reflect

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-trivial-first-homology-contractible-factor».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.TrivialFirstHomologySpace X) → (TopologyByExample.TrivialFirstHomologySpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.TrivialFirstHomologySpace Y) → (TopologyByExample.TrivialFirstHomologySpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace Y)) :=
  ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-trivial-first-homology-reflects».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace X)) ∧ ((TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace Y)) :=
  TopologyByExample.CWComplexes.prod_trivialFirstHomology_reflect

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rationally-acyclic-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    PreconnectedSpace X :=
  TopologyByExample.CWComplexes.rationallyAcyclic_connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rationally-acyclic-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.SatH.pathPreconnected_of_rationallyAcyclic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.rationally-acyclic-torsion-free-homology-implies-acyclic» (X : Type _) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.TorsionFreeHomologySpace X] :
    TopologyByExample.AcyclicSpace X :=
  TopologyByExample.CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-aspherical-implies-acyclic» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.AcyclicSpace X :=
  TopologyByExample.LocalHomotopy.acyclic_of_simple

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-connected» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    PreconnectedSpace X :=
  TopologyByExample.CWComplexes.simplyConnected_connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-finite-fundamental-group» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.simplyConnected_finiteFundamentalGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-nonempty» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    ¬(IsEmpty X) :=
  TopologyByExample.not_isEmpty_of_simplyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.simplyConnected_torsionFreeFundamentalGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-trivial-first-homology» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
  TopologyByExample.simplyConnected_trivialFirstHomology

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
theorem «conditional_rule.subsingleton-acyclic-implies-contractible» (X : Type _) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AcyclicSpace X] :
    ContractibleSpace X :=
  TopologyByExample.CWComplexes.subsingleton_acyclic_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-h-space-implies-contractible» (X : Type _) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsHSpaceStructure X] :
    ContractibleSpace X :=
  TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible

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
theorem «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.subsingleton_abelianFundamentalGroup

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
theorem «conditional_rule.subsingleton-implies-aspherical» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AsphericalSpace X :=
  TopologyByExample.CWComplexes.subsingleton_aspherical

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
theorem «conditional_rule.subsingleton-implies-finite-fundamental-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup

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
theorem «conditional_rule.subsingleton-implies-torsion-free-fundamental-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
  TopologyByExample.CWComplexes.subsingleton_torsionFreeFundamentalGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-torsion-free-homology» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
  TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-trivial-first-homology» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
  TopologyByExample.CWComplexes.subsingleton_trivialFirstHomology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-not-contractible-implies-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
  TopologyByExample.CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-rationally-acyclic-implies-contractible» (X : Type _) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.RationallyAcyclicSpace X] :
    ContractibleSpace X :=
  TopologyByExample.CWComplexes.subsingleton_rationallyAcyclic_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.LocalHomotopy.abelian_of_zeroDimensional

end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
