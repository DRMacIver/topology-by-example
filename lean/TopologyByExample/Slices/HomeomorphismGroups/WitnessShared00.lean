/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.ForbiddenTriples.GamesExamples
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderMoreUpper
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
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
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2K6KRVR2LTCO : Nontrivial (WithDiscreteTopology ℝ) := by
  have h2 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h2
theorem fact6PZ2CYFNZ763 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h3 : Nontrivial (WithDiscreteTopology ℝ) := condition2K6KRVR2LTCO
  propLogicK6Q4DY2NJH63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem factK3FZUPELK5WB : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factZE45X2SKL3TN : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h9 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h9
  have h10 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h9
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h10
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h9
    let h_infinite := h10
    exact (Infinite.not_finite))
theorem fact3HNWCMST3GC6 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ factK3FZUPELK5WB factZE45X2SKL3TN (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem factQK3BAC6JLWFY : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicNKU4AAMQSKQG _ _ fact3HNWCMST3GC6 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact6W3HEVMWPQFC : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact3K75A7Z5AE6E : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem factFXLCPT3ASATC : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact3K75A7Z5AE6E (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem factBYIIO5I6IPXX : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogicILAKSUV5ZV37 _ _ _ fact6W3HEVMWPQFC factFXLCPT3ASATC (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem factRPVJUOGCE5H6 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factBYIIO5I6IPXX («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact3T6EW3ZSVBJ5 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem factPJSHMPQU5QP4 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact3T6EW3ZSVBJ5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem factQIQAPTNGZWDQ : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factPJSHMPQU5QP4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact2JNLU6OJMLGD : TopologyByExample.HomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factQIQAPTNGZWDQ (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem factU7EIR3FDZGPU : ¬(LocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ fact3HNWCMST3GC6 («conditional_rule.countable-power-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem factGGWRXHIC62J2 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicDO3MC2H3PK2H _ _ _ _ factRPVJUOGCE5H6 fact2JNLU6OJMLGD factU7EIR3FDZGPU (fun _ _ _ ↦ «conditional_rule.totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem factKGEKHVUOHFYR : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h38 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h38
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h38
    exact (not_countable))
theorem fact7DOPPSE2MYTN : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4UB2S7LKD7V7 _ _ _ factK3FZUPELK5WB factKGEKHVUOHFYR (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem factSJPH7UI5OZJL : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ fact7DOPPSE2MYTN (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem factFIKQ2BBQSTRE : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicNKU4AAMQSKQG _ _ factSJPH7UI5OZJL («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem factRVFYDAIE7BQS : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogicCMPIRBUYC3IY _ _ factFIKQ2BBQSTRE (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (h1 := h1))
theorem factWN7XC62U3HIZ : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h44 : Nontrivial (WithDiscreteTopology ℝ) := condition2K6KRVR2LTCO
  propLogicUPTMO4QO3ZH6 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem factVQDULEIEZN2V : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factZE45X2SKL3TN (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem factQDH6AOJTMZWH : ¬(DiscreteTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicQVVFWS6YJUX6 _ _ factVQDULEIEZN2V («conditional_rule.countable-power-discrete» (X := (WithDiscreteTopology ℝ)))
theorem factOEESMOPXC6SE : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact3K75A7Z5AE6E factKGEKHVUOHFYR (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem factW62W5AKY4R4X : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicNKU4AAMQSKQG _ _ factOEESMOPXC6SE («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem factBBTIUWRM7AVC : ¬(Finite (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factW62W5AKY4R4X (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem factSI6KYHRGPAAV : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factWN7XC62U3HIZ (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem factQSF6EYBNHR3I : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2JNLU6OJMLGD (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem factFWDWS3W55STY : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factK3FZUPELK5WB factVQDULEIEZN2V (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem factDO7UM62I33SA : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicAHLBXSEGHYIE _ _ factFWDWS3W55STY («conditional_rule.countable-power-hfpp-reflects» (X := (WithDiscreteTopology ℝ)))
theorem factKX3O56LCA4ZP : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ factK3FZUPELK5WB factVQDULEIEZN2V (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem factCW4TX75IATJ4 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factKX3O56LCA4ZP («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem factISXZDUCPQPHH : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem factVFHU6BQV4GG2 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factISXZDUCPQPHH («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem factDY2QQQKSG7ZQ : TopologyByExample.OpenOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact2JNLU6OJMLGD (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem factT2OETKWZDQXY : ¬(TopologyByExample.RigidSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h75 : Nontrivial (WithDiscreteTopology ℝ) := condition2K6KRVR2LTCO
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
theorem factDZM6JGXEPQ3B : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ fact6W3HEVMWPQFC («conditional_rule.countable-power-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem factDTZJAAOB7JCX : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogicILAKSUV5ZV37 _ _ _ factDZM6JGXEPQ3B factDY2QQQKSG7ZQ (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem factFBQU5KX725OI : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factFXLCPT3ASATC («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact2GWMHHM5CSAP : TopologyByExample.StronglyTwoHomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem factOE6AIDVSNH6X : ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum
theorem factWX2J22GJJVB5 : TopologyByExample.HasClosedPoint (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOE6AIDVSNH6X (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem factKREAG4TBOH5B : T1Space (WithDiscreteTopology ℝ) :=
  propLogicLLVWTUDTSYOY _ _ _ fact2GWMHHM5CSAP factWX2J22GJJVB5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem factZRHZEX2EPO5S : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factKREAG4TBOH5B («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem factYZ7D7U77WUOJ : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factISXZDUCPQPHH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem factTDS56W6IHSKK : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factYZ7D7U77WUOJ («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem factQGMYVE2D5JXA : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h96 : Nontrivial (WithDiscreteTopology ℝ) := condition2K6KRVR2LTCO
  propLogicFX5GQOJ22DN7 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem factTTH5JFA3FRHK : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem factFEKHBV24A2NF : T0Space (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ fact653MRF5ZY6ZJ («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h109 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h109
  (by
    let X := ℕ
    let h_infinite := h109
    exact (Infinite.not_finite))
theorem fact5LENA632WBRE : ¬(Subsingleton ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact4Z7JRZS7IMMT (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem factGSPCVKOYXBRA : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ fact5LENA632WBRE («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem factFNFY4O7QCT7F : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factTTH5JFA3FRHK factFEKHBV24A2NF factGSPCVKOYXBRA (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
theorem factSKJD3FISHEVW : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
theorem fact6QLTETACSYGQ : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factSKJD3FISHEVW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem factBA33FGCTH5EN : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ factVFGF4EY7LHEF («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem factP674HZ4WDDYT : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem factAYT723KE6FN7 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem factBBYOC3E5WOK3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factAYT723KE6FN7 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem factXTPYIX4NOJ7A : ¬(PreconnectedSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem factCSCEZPFMP6G3 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ factXTPYIX4NOJ7A («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem factBT6N3LDMDCVD : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem factQKYQHGSQS6WJ : SecondCountableTopology ℕ :=
  propLogic2ONNXVYZFURY _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem factKH3PD26I725J : SecondCountableTopology (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factQKYQHGSQS6WJ («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem factTIHFQXKXT73R : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factBDRKDOJASCVW («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem factDOUOCIB5PEX5 : ¬(Finite (ℕ → ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factP674HZ4WDDYT (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem factT3ZWB44OM2BL : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogicHRVXQ7VN7D5F _ _ _ _ _ factBBYOC3E5WOK3 factKH3PD26I725J factTIHFQXKXT73R factDOUOCIB5PEX5 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-polish-countable-homeo-implies-finite» (X := (ℕ → ℕ)))
theorem factJFCQLTX7VCLQ : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
theorem factJ4ENNMWRIZNB : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogicHSOW4744KAQM _ _ factJFCQLTX7VCLQ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem factDK2VU2T23QOX : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem factHGPMQ6ALBPPA : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factDK2VU2T23QOX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem factSPOOHTDKURAY : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factHGPMQ6ALBPPA (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
theorem factVHE5QULBVP2H : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factSPOOHTDKURAY (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
theorem factGFKFR5NLJZ3A : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogicZZGHTQPGM6GV _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem factU3N3TVTXNVRE : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogicAHLBXSEGHYIE _ _ factGFKFR5NLJZ3A («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
theorem factVKESGRVJNIVL : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factXTPYIX4NOJ7A («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact3PQJRGBLGRZY : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem factQ4W7S2NVTA36 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ fact3PQJRGBLGRZY («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact6QRCJBQEHPBU : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTTH5JFA3FRHK (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
theorem fact7AMDM4YOZFDW : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factP674HZ4WDDYT (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h166 : Countable ℕ := inferInstance
  let : Countable ℕ := h166
  (by
    let X := ℕ
    let h_countable := h166
    exact (inferInstance))
theorem factDA5EWWZ2Q4L7 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem factS3AVZIU5ZFIB : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factDA5EWWZ2Q4L7 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem factBDIO5CAMVCXU : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
theorem factJQXWITHINZAS : TopologyByExample.VanDouwenDSpace (ℕ) :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-van-douwen-d-space» (X := (ℕ)))
theorem factJLP57V5TYRIU : T1Space ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factBDIO5CAMVCXU factJQXWITHINZAS (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (ℕ)) (h2 := h2))
theorem fact2BL7I3WPHVZ6 : T1Space (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factJLP57V5TYRIU («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem factSKNEE3JBF5W7 : T2Space ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact32SZLID7SGOF : T2Space (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factSKNEE3JBF5W7 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem factUVHLNSEAZAAW : TotallyDisconnectedSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ factJY2G4VY62ZXB factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (ℕ)))
theorem factV7XBV4C2KWCK : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factUVHLNSEAZAAW («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem factP4C25VP3MT7I : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogicCEAWPNL42FWE _ _ _ factSKJD3FISHEVW factP674HZ4WDDYT (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem factBSS7UQKQBHIL : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem fact3XJRNCB7X3CL : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factANZ7ISNLWEWF : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factAF37O2K4XGOZ : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicNDFIW4KYMVYV _ _ _ fact3XJRNCB7X3CL factANZ7ISNLWEWF (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factH3YDGOKDUN5R : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem fact3AL74IFUBIJZ : T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem fact4HZT25GQMDCV : T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
  propLogicOVQ5B3QYRHE2 _ _ fact3AL74IFUBIJZ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factBMILTHRFSD2M : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factJNEHUP4AQBYQ : ¬(T25Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicBTI3WTX5LYSO _ _ factBMILTHRFSD2M (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem fact5G7DAWRUDQN2 : ¬(RegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicNXLAYIACK4BU _ _ _ fact4HZT25GQMDCV factJNEHUP4AQBYQ (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factSMWKNVVGEVJL : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicHSOW4744KAQM _ _ fact5G7DAWRUDQN2 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factLLJUB7C64K6Q : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factIXWGUYETY36T : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicHSOW4744KAQM _ _ factBMILTHRFSD2M (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem fact53S7DRD7JJKK : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicHSOW4744KAQM _ _ factIXWGUYETY36T (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factMIOXP7UWLJMI : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicHSOW4744KAQM _ _ factANZ7ISNLWEWF (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factJWEYFAX4M4VB : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicBTI3WTX5LYSO _ _ factLLJUB7C64K6Q (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factTS4GKEASWY4F : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.spectrumNoDispersion
theorem factFVYPX46OYSI4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factX7BCVK6VND5K : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factQ32W6W4FJAHF : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem fact6XFLKKYGHJT7 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic7P4VMALEVM6E _ _ _ factQ32W6W4FJAHF factAF37O2K4XGOZ (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factUNL7SH7CXXZM : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicBTI3WTX5LYSO _ _ factJWEYFAX4M4VB (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem fact3QYG2VNCWAFR : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.notSeparable
theorem factMGJ33CSVCMOX : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.spectrum
theorem factKC6GB75ND7X6 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2I2ZZXXGPT5M _ _ _ _ fact3AL74IFUBIJZ factMGJ33CSVCMOX factANZ7ISNLWEWF (fun _ _ _ ↦ «conditional_rule.t1-slh-torsion-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factA4UHBKNU3NSK : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicBTI3WTX5LYSO _ _ factTS4GKEASWY4F (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
theorem factUPZMMXAU2WGX : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
theorem factWIIELJ43IZT6 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
theorem factQAVOACWS42HF : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem factQTLM7XM72N3V : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2ONNXVYZFURY _ _ factQAVOACWS42HF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factUEQCI5DFHP3N : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2ONNXVYZFURY _ _ factQTLM7XM72N3V (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factCE6ZUSMRQZRC : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
theorem factBQPRXUJEFK7W : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2LID34P6SCUI _ _ factCE6ZUSMRQZRC (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factG6VX4MAGOAPC : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBJIOELIN6UBV _ _ _ _ _ factUPZMMXAU2WGX factWIIELJ43IZT6 factUEQCI5DFHP3N factBQPRXUJEFK7W (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factRQ3UCZOO5P76 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
theorem fact66KQ6T35573N : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicHSOW4744KAQM _ _ factRQ3UCZOO5P76 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factPGAKJHNDGK5A : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeContinuum.Space :=
  propLogicB6XQEAJICZUX _ _ _ factUPZMMXAU2WGX factWIIELJ43IZT6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factWWFF5YLF4SGA : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
theorem factWGYQ4P3JYF3R : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factWWFF5YLF4SGA factWIIELJ43IZT6 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factHX5RS2HYGNMW : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factUPZMMXAU2WGX factWGYQ4P3JYF3R (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factCEFDYPNAXD5I : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factUEQCI5DFHP3N factHX5RS2HYGNMW (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factFO5HTSZA5AV4 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeContinuum.Space) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_piCharacter))
theorem fact36UVPIUMQJ66 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic5WFBFOOQH3TN _ _ factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factX7PIX676BYQG : ¬(DiscreteTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicHSOW4744KAQM _ _ fact36UVPIUMQJ66 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factMHW7LCPZ676V : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factUEQCI5DFHP3N factBQPRXUJEFK7W (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact34K6R5JDGI2U : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUEQCI5DFHP3N (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factZZKHGWQOTNQN : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFO5HTSZA5AV4 (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factYU3AAZ2E7IHE : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicIKPKEEQQCJIO _ _ _ _ factUPZMMXAU2WGX factUEQCI5DFHP3N factRQ3UCZOO5P76 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact75JGGIZD5RSJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZZKHGWQOTNQN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact7G4LY6F377PI : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2ONNXVYZFURY _ _ factUEQCI5DFHP3N (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factQFCKUNO6ZKJP : ¬(Subsingleton TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact66KQ6T35573N (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factHOOC6ICAGLFC : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factUEQCI5DFHP3N factQFCKUNO6ZKJP (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factJ665OG7JBF63 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
theorem factMEAHXZOEB3PN : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
theorem factIW7P4XLNJLGF : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factMEAHXZOEB3PN fact7G4LY6F377PI (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factWZ3LHVPPEI7E : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factWIIELJ43IZT6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact63YPOAU5RNYS : T0Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factWZ3LHVPPEI7E (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem factKALV3EJUHS6L : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factKP2X2MM4NWXY : T0Space Bool :=
  propLogic2ONNXVYZFURY _ _ factDXS7A3AEBYTZ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem factXKCA2SNCBRKI : T0Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factKP2X2MM4NWXY («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h267 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h267
  (by
    let X := Bool
    let h_nontrivial := h267
    exact (not_subsingleton X))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem factCUE3PJ65QAKL : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factKALV3EJUHS6L factXKCA2SNCBRKI factM6MNJHGZ2VKI (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h273 : Finite Bool := inferInstance
  let : Finite Bool := h273
  (by
    let X := Bool
    let h_finite := h273
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factD66FVHDWD7OV : CompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDQORMFDCDOSA («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact4NCCQX6AJKOT : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem factF3TXXHE7LFMZ : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ fact4NCCQX6AJKOT («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem factI4CIH7HY653J : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem factMCX7EKVT3VTI : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem factQ4F3KMPHVJKR : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem factZ7X4W6W3XNOM : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factQ4F3KMPHVJKR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem factZ4LIDUUYOPXW : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factZ7X4W6W3XNOM (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem factQD4XOBC7PB3Y : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic7P4VMALEVM6E _ _ _ factZ4LIDUUYOPXW factI4CIH7HY653J (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem factZIAOTL3BEJVR : ¬(Finite (ℕ → Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factI4CIH7HY653J (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem factNB64YOUWEL55 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem factJNZQUIQNP5H4 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogicHSOW4744KAQM _ _ factNB64YOUWEL55 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact3BELMNYEYRYN : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factZ4LIDUUYOPXW (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact3XDCPFZ2Y5CU : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogicZZGHTQPGM6GV _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem factXMEK3QJDUOQB : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogicAHLBXSEGHYIE _ _ fact3XDCPFZ2Y5CU («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem factZ66TQWN3CUB6 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem factI6M7N4X37LMJ : ZeroDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem factGEQMZFXENIYF : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factI6M7N4X37LMJ («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factBT7MKTLRPNFQ : SecondCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factXPUREMU64WBM («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem factSQAA5WZHYY7Z : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogicWBBTYHPJ47UW _ _ _ _ _ factGEQMZFXENIYF factF3TXXHE7LFMZ factBT7MKTLRPNFQ factM6MNJHGZ2VKI (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem factOUEST6CZUD25 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogicVXPYTCAQVOBL _ _ _ fact7MBE5QM3AHDX fact5IWEQYX7BZJ7 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem factIVLTXHFEXM4G : T1Space Bool :=
  propLogic2ONNXVYZFURY _ _ factOUEST6CZUD25 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact5GLI347YJ3VN : T1Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIVLTXHFEXM4G («conditional_rule.countable-power-t1» (X := (Bool)))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact5HGB5JK5XPOU : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem factZ3ROQCLJ63DT : TotallyDisconnectedSpace Bool :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factDQORMFDCDOSA factUALHLJXZ5F6V fact5HGB5JK5XPOU (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem factY4JKAKQJQ4AV : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factZ3ROQCLJ63DT («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem factO3ML7JGPAGWD : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem factX3D5YINU6XVZ : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact5XGENBAJDT2P : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogicNXLAYIACK4BU _ _ _ factO3ML7JGPAGWD factX3D5YINU6XVZ (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem factTSC4N3S2LMXY : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem factIY3QLZ5QH3WA : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem factMIQEADWWAXHN : WeaklyLocallyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem factKXM4P5V2OUKI : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogicNA4FZDH3CX7X _ _ _ factIY3QLZ5QH3WA factMIQEADWWAXHN (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact5BWAV6W2AMRC : CompletelyRegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact5BF4YIWU5KYP : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factQXCBVKXH47MD : ¬(ZeroDimensionalSpace Circle) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factZDGZINGKFVX6 factIY3QLZ5QH3WA factHX7DJF3KQS3K (fun _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact2PKR7OFCGQRC : ¬(Countable Circle) :=
  propLogicYBXLQPAK6EFF _ _ _ fact5BWAV6W2AMRC factQXCBVKXH47MD (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (Circle)))
theorem factWA4Q7P5DOF7M : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact4GQDWPDDYQYM : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem factMPOZHKJOSQ6I : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogicEQZXJHKU5NX6 _ _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 fact4GQDWPDDYQYM (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem factVSCMPKVDORVT : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMPOZHKJOSQ6I fact2PKR7OFCGQRC (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem factJETZUMMSPDJB : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem factGLFI637JXYDA : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogicHSOW4744KAQM _ _ factX3D5YINU6XVZ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h358 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h358
theorem fact346XHJ7BJDIW : ¬(Subsingleton Circle) :=
  have _h359 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicBTI3WTX5LYSO _ _ fact5BF4YIWU5KYP (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem factBKJEVG7OKWW4 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogicZZGHTQPGM6GV _ _ _ factUGFSLWTW37TR fact346XHJ7BJDIW (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact3YBNUIIUYUH2 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factO3ML7JGPAGWD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem factK6TBV6VPJPSI : LocallyCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem factNBVA7GFR3M6M : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact74C5KRSTCBAD : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factNBVA7GFR3M6M (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem factYXUGHMYWRI77 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem factF4RIIKJRLRUL : RegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact5L5GDQRN34BW : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factGLFI637JXYDA (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem factTGINRJEPPBZW : TopologicalSpace.SeparableSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem factZMIH2WLE7WN7 : SecondCountableTopology Circle :=
  propLogicB6XQEAJICZUX _ _ _ factIY3QLZ5QH3WA factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem factHJL5TOA66M42 : T0Space Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factTGINRJEPPBZW factWA4Q7P5DOF7M (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem factWAWTMTDH57HF : T2Space Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem factOVXCWNN4WN4W : T1Space Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem factSBM5QDAJRNIY : ¬(TotallyDisconnectedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factYXUGHMYWRI77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact53BZCRRL74LC : ¬(TotallySeparatedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factSBM5QDAJRNIY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem factMXVWA6YAETVL : TopologyByExample.WellFilteredSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factF4RIIKJRLRUL (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (Circle)))
theorem fact2CNDQHD2RQF5 : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.SampleTrivialResolutions.cocountableTopology_pSpace))
theorem factMIXEBUR2NABF : TopologyByExample.BasicallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2CNDQHD2RQF5 (fun _ ↦ «conditional_rule.p-space-implies-basically-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factXDITB54EFPHH : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
theorem fact2H7TOVOJAFFH : TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factXDITB54EFPHH (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factQPFG2XZNSRYZ : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h394 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h394
  (by
    let X := ℝ
    let h_uncountable := h394
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
theorem factXN5V43UDCZ4L : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h398 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h398
  (by
    let X := ℝ
    let h_uncountable := h398
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem factKK2KANF6RTMC : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factXN5V43UDCZ4L (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factGJXCDHAL7ER6 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factMIXEBUR2NABF factKK2KANF6RTMC (fun _ _ ↦ «conditional_rule.basically-disconnected-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factCQWQVR4B5RDS : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_cdh
theorem factC6Y36MNIEWSJ : TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact2H7TOVOJAFFH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factM4ZBDAXZEQQY : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factC6Y36MNIEWSJ (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factKLRCSTY7PWCG : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem factBKK3LXXM6TMN : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h406 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h406
  (by
    let X := ℝ
    let h_uncountable := h406
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem factVGEHWAY5Z7LA : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem factQGMJTNJGMRI2 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factBKK3LXXM6TMN (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factBQHIZV2HQA2B : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h412 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h412
  (by
    let X := ℝ
    let h_uncountable := h412
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem factRLBLHAQRHPYU : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicYBXLQPAK6EFF _ _ _ factVGEHWAY5Z7LA factBQHIZV2HQA2B (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factW7LCEOYD2LWT : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_slh
theorem fact5L7VLO3FQXPZ : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factW7LCEOYD2LWT (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem factSLNXFEIEW5TO : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem factIW6MV2RDQ7H2 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factSLNXFEIEW5TO (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact5UOXRVU5EYUJ : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factQPFG2XZNSRYZ (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact6ESMES743OH4 : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.refined_abelian
theorem factHO3YTJUKTIUH : T0Space TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.t0Space
theorem factZHV7DYA63CSQ : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIXZVTEKG3BWA : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := by
  have h425 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h424 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) factZHV7DYA63CSQ h425
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factK656QGRQ2LUG : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h426 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h423 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) factIXZVTEKG3BWA h426
  exact h423
theorem factZTA5BW2V4KMI : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.not_t1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factFBWWBWLUW5DA : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h427 : (CompactSpace TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h422 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic2SQ2YRDKP7F7 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) factHO3YTJUKTIUH factK656QGRQ2LUG factZTA5BW2V4KMI h427
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZXMNPP5GK5O7 : ¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h428 : ((CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X))
  have h421 : ¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogic65OWCPMFE6TS (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (CompactSpace TopologyByExample.Spaces.GapGrid.X) factFBWWBWLUW5DA h428
  exact h421
theorem factHHT4JDKN7YMF : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := TopologyByExample.Spaces.GapGrid.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTHQEMS2K5YRX : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h434 : (TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h433 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X) := propLogicPO62FX7M2V75 (TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) factK656QGRQ2LUG factZTA5BW2V4KMI h434
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factR6DZMNNAE4YX : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h435 : (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.well-filtered-t0-implies-d-space» (X := X) : TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X)
  have h432 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X) := propLogicHXGCY2TARWSJ (TopologyByExample.DSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X) factHO3YTJUKTIUH factTHQEMS2K5YRX h435
  exact h432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVDVZ4S4FO5Z4 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h436 : (((TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-well-filtered» (X := X) : ((TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X)))
  have h431 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicFMFBO3QBI4TO (TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.GapGrid.X) factR6DZMNNAE4YX h436
  exact h431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZGMA2YX4FHOF : ¬(RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h437 : (RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    exact («conditional_rule.regular-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h430 : ¬(RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicHSOW4744KAQM (RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factVDVZ4S4FO5Z4 h437
  exact h430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact63T6UYV2LZ2A : ¬(CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h438 : (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h429 : ¬(CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicHSOW4744KAQM (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (RegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factZGMA2YX4FHOF h438
  exact h429
theorem factLR7ZUWLJRBKO : Countable TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNCVOABNUM7JX : Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h440 : ((Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-countable» (X := X) : (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X))
  have h439 : Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicKYWSBY647C7G (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (Countable TopologyByExample.Spaces.GapGrid.X) factLR7ZUWLJRBKO h440
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2JDOX44FMEC7 : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h444 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h443 : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) factIXZVTEKG3BWA h444
  exact h443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factWZQHC5WAEYIK : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h445 : (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h442 : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicIRMZMUXRMMDI (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) fact2JDOX44FMEC7 fact6ESMES743OH4 h445
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJ3WUU2TYBAEO : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h446 : (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h441 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicB6XQEAJICZUX (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factNCVOABNUM7JX factWZQHC5WAEYIK h446
  exact h441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIT5QGQEEZWQH : ¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h448 : (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h447 : ¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicBTI3WTX5LYSO (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factHHT4JDKN7YMF h448
  exact h447
theorem fact6HB44VYC4ZRI : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.MediumCluster10.gapGrid_not_anticompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factPW7LUKQY4ZMI : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := by
  have h451 : (Finite TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h450 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := propLogicBTI3WTX5LYSO (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact6HB44VYC4ZRI h451
  exact h450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZNN4J424RMYD : ¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h452 : ((Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X))
  have h449 : ¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogic65OWCPMFE6TS (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (Finite TopologyByExample.Spaces.GapGrid.X) factPW7LUKQY4ZMI h452
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBXIFEFPSZP62 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h455 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (Finite TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.GapGrid.X)
  have h454 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic7P4VMALEVM6E (Finite TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) factIXZVTEKG3BWA factPW7LUKQY4ZMI h455
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factQSIABFFHMYRT : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h456 : (((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h453 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicFMFBO3QBI4TO (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) factBXIFEFPSZP62 h456
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZC6Q4IDOTAVT : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h459 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h458 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) factIXZVTEKG3BWA h459
  exact h458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factM2YDUXESEJBR : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h460 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h457 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) factZC6Q4IDOTAVT h460
  exact h457
theorem factK7SLATEPENIK : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4VJ54UOAWFM5 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h463 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h462 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic2ONNXVYZFURY (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) factK7SLATEPENIK h463
  exact h462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGLRWKHSN6ZRJ : FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h464 : (((FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-first-countable» (X := X) : ((FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))))
  have h461 : FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicA2XFCKKYOPPL (Countable TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) factLR7ZUWLJRBKO fact4VJ54UOAWFM5 h464
  exact h461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6EJ4CI2KYV2Y : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h466 : (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h465 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogic7P4VMALEVM6E (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) fact2JDOX44FMEC7 factIT5QGQEEZWQH h466
  exact h465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLWH3UFMAQD6L : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := by
  have h469 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) → (Finite TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite TopologyByExample.Spaces.GapGrid.X)
  have h468 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := propLogic7P4VMALEVM6E (Finite TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) factZHV7DYA63CSQ factPW7LUKQY4ZMI h469
  exact h468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factFDBUQYQ5E3E5 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h470 : (((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X)))
  have h467 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicFMFBO3QBI4TO (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) factLWH3UFMAQD6L h470
  exact h467
theorem factB73OD4A2BASC : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHERYSNJUZORA : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h472 : (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h471 : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogic2ONNXVYZFURY (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factB73OD4A2BASC h472
  exact h471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factUEGAJZHVZ25A : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
  have h477 : (Subsingleton TopologyByExample.Spaces.GapGrid.X) → (Finite TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite TopologyByExample.Spaces.GapGrid.X)
  have h476 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := propLogicBTI3WTX5LYSO (Finite TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) factPW7LUKQY4ZMI h477
  exact h476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7L2HCUHG736P : ¬(Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h478 : ((Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X))
  have h475 : ¬(Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogic65OWCPMFE6TS (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (Subsingleton TopologyByExample.Spaces.GapGrid.X) factUEGAJZHVZ25A h478
  exact h475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIZW72JJMVT4V : ¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h479 : (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h474 : ¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogic35ABAMOZBBM3 (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factB73OD4A2BASC fact7L2HCUHG736P h479
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factEJJFYRDH7R24 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h480 : (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h473 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factIZW72JJMVT4V h480
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factYA2WL3K4XKAM : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h482 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h481 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicOVQ5B3QYRHE2 (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) factK656QGRQ2LUG h482
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact36EEAA36WCXZ : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h485 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)
  have h484 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := propLogicBTI3WTX5LYSO (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) factBXIFEFPSZP62 h485
  exact h484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factCM4Q4IFAYPON : ¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h486 : (((TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X)))
  have h483 : ¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicFMFBO3QBI4TO (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact36EEAA36WCXZ h486
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKIN5EUIS6TMF : SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h488 : (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h487 : SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicVXPYTCAQVOBL (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (FirstCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factNCVOABNUM7JX factGLRWKHSN6ZRJ h488
  exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factPYRFGZ3IZ5MH : T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h492 : (((T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))))
  have h491 : T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicQ2XXCAEDUIB6 (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) h492
  exact h491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2DVPFTSIWXY7 : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h493 : (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h490 : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := propLogicOVQ5B3QYRHE2 (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factPYRFGZ3IZ5MH h493
  exact h490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factEHFS3RAZDIXI : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h494 : (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    let : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h489 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) fact6ESMES743OH4 fact2DVPFTSIWXY7 factIT5QGQEEZWQH h494
  exact h489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factOOTRHS3RB3GO : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := by
  have h498 : (R0Space TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h497 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := propLogicPO62FX7M2V75 (R0Space TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) factHO3YTJUKTIUH factZTA5BW2V4KMI h498
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factPBS4IYUVYVH7 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h499 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h496 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic35ABAMOZBBM3 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) factK656QGRQ2LUG factOOTRHS3RB3GO h499
  exact h496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factRKMAGYXCFDVR : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h500 : (((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h495 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicFMFBO3QBI4TO (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) factPBS4IYUVYVH7 h500
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factMLBQL37PHEO2 : ¬(TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
  have h502 : (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))
  have h501 : ¬(TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) := propLogicHXGCY2TARWSJ (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) factHERYSNJUZORA factIT5QGQEEZWQH h502
  exact h501
theorem factH5K62LYUTHVU : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact7CFA3XEKTBXX : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem factFITWG6JSBWWP : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem factKRZ7YSPDVLIO : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factFITWG6JSBWWP (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem factMBKX3KC6WEL3 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factHGPMQ6ALBPPA (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact276S4DMEXZMQ : LocallyConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact6HY7KDKBXEKP : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem factNAWIMDTG2VVS : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ fact6HY7KDKBXEKP (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem factRHOQJCC7R4IO : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factH5K62LYUTHVU (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem factATAFY2U5HCXZ : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic35ABAMOZBBM3 _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact2THHJDDUCC6Q : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem factF7R3VDAWISQO : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h526 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h526
  have h527 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h526
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h527
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h526
    let h_infinite := h527
    exact (Infinite.not_finite))
theorem factIFF6RNNSGWHQ : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ fact2THHJDDUCC6Q factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionBLYAKANVLBQS : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h531 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h531
  have h532 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h531
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h532
  have h530 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h531
    let h_infinite := h532
    exact (inferInstance))
  exact h530
theorem factR3L75QXG3GMC : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h533 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicOVQ5B3QYRHE2 _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factOXSKYCW27TVM : TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factR3L75QXG3GMC (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factFCS7NXTGJ35D : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ fact2THHJDDUCC6Q factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factSJLJEIMQ2AVQ : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factMNAFBOUNFPHM : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h542 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h542
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h542
    exact (not_countable))
theorem factWO5HPB6QQPJK : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact2THHJDDUCC6Q factMNAFBOUNFPHM (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem factW3AAS5KZAZNM : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ fact2THHJDDUCC6Q factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact3VS4X3HBHCRL : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factW3AAS5KZAZNM (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact3WVUMIISBNIB : TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factOXSKYCW27TVM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact5LD7LKUB3MHQ : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact3WVUMIISBNIB (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factDZ3YHNADYTTM : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factPGHOQJTX7H3C : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factFNETJB5N3XTA : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factIFF6RNNSGWHQ (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factIUCMIJJDF4QD : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factBWDGXWJ3PYCM : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factWO5HPB6QQPJK (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact2KYZZ6B6JDHK : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factHG6SFC4PNP6K : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factIUCMIJJDF4QD (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factKMKZ6SA6OMOW : TopologyByExample.VanDouwenDSpace (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2ONNXVYZFURY _ _ fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-van-douwen-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factVHQ3Z4DNMRF2 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicB6XQEAJICZUX _ _ _ fact2KYZZ6B6JDHK factKMKZ6SA6OMOW (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact3RSABESDTSZO : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ factPGHOQJTX7H3C (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factOZ26GRK3SJN3 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2THHJDDUCC6Q factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factXC5ZBSVKEHAS : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factIUCMIJJDF4QD factVHQ3Z4DNMRF2 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem factLFXFDB237QQL : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
theorem factGR4LQJNUTVAW : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
theorem factGM427PHMRZVR : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factLFXFDB237QQL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factXLRFNUYB2Q6F : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factOO27OHBZLT2N : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factUQIWML6CSQI6 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factXLRFNUYB2Q6F (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact53A5U2KIMSCO : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factOO27OHBZLT2N factUQIWML6CSQI6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factO5X6XJ6GJDOF : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factBJJKD27O2K5H : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem factDR4IJU3JCRNP : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factBJJKD27O2K5H (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factL5ASPYUE5NW2 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factOO27OHBZLT2N (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factJ3C6TJWIOMQI : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factL5ASPYUE5NW2 factUQIWML6CSQI6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factQJ4LHUIIIZC5 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
theorem factMNA3O55LJPIY : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ fact53A5U2KIMSCO factDR4IJU3JCRNP factO5X6XJ6GJDOF factJ3C6TJWIOMQI factQJ4LHUIIIZC5 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact54C2NL2RTFHL : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factGM427PHMRZVR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factOYB62SPGF5QU : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact54C2NL2RTFHL (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factVZ6NZ625DHES : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGR4LQJNUTVAW (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factPY23J2EH4IRT : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factLFXFDB237QQL factVZ6NZ625DHES (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factQI7B4BJKHYG2 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ fact54C2NL2RTFHL (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factO64FDBHVQW7D : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
theorem factEWATEF2HCZK5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
theorem factHKL44CQTR3Y6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicYFONIEFLNX4A _ _ _ factO64FDBHVQW7D factEWATEF2HCZK5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
theorem factH734G6Z2BWRW : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ factOO27OHBZLT2N (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact2R5R3WZ7NPBA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicVN5QE4IYNRUD _ _ _ _ _ factO5X6XJ6GJDOF factXLRFNUYB2Q6F factH734G6Z2BWRW factHKL44CQTR3Y6 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factXKITOFEEEWUT : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factH734G6Z2BWRW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem factJHJMDB5S7YV3 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXKITOFEEEWUT (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact2JWGDBHIT6OK : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factEWATEF2HCZK5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact5YVVCS5Y5E6L : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2JWGDBHIT6OK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact63YOKCFWM37N : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem factR2C7GIIIXY3Z : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact5HJLJBAHOJDP : TopologyByExample.CountableEndomorphisms Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Bool)))
theorem factY2JJ42KV6553 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic2ONNXVYZFURY _ _ fact5HJLJBAHOJDP (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Bool)))
theorem factVVDGSHEDHXAW : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic2ONNXVYZFURY _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact6TTNJ44ZKYAK : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic6WHBTTNKKPNE _ _ _ fact3XDCPFZ2Y5CU factMCX7EKVT3VTI (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem factIOQ6Q43AIWP6 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic2ONNXVYZFURY _ _ factVVDGSHEDHXAW (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem factHGLFX3G4MJWL : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
theorem factWURFYKNVL554 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem factZYAIY5AKYIML : CompactSpace TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem factYGHIXWDPNMXY : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem factS7MFUX6G5PEB : ¬(TopologyByExample.SemiregularSpace TopologyByExample.FourPointCrown) := TopologyByExample.MediumCluster1MainClosures.FourPointCrown.not_semiregularSpace
theorem fact4AB5K37OUWXQ : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ factS7MFUX6G5PEB (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.FourPointCrown)))
theorem fact5IJVRQDP2FYT : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ fact4AB5K37OUWXQ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem factNHK25I5ZVUSG : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem factQ7FDXYDT2IEO : TopologyByExample.CountableEndomorphisms TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.FourPointCrown)))
theorem factHYKIANKDYLYO : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factQ7FDXYDT2IEO (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem factIXL26KKHI4A5 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem factKR2NKW7RD37T : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogicMOXRQAPASZVF _ _ _ factIXL26KKHI4A5 factS7MFUX6G5PEB (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
theorem factIVJ4QCQ6ARWV : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ factKR2NKW7RD37T (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.FourPointCrown)))
theorem fact2DZNHHLSYH3Y : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem factL2OVGAPPLGFR : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem factXYBZ3O7LXMQV : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact5OHSU2SD464C : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogicBTI3WTX5LYSO _ _ factIXL26KKHI4A5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem factMSTLCRRLGM5K : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogicHSOW4744KAQM _ _ fact5OHSU2SD464C (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem factXHRH4IJ4M6QZ : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact5X55OSTYJJVY : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factZYAIY5AKYIML factXHRH4IJ4M6QZ factIXL26KKHI4A5 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem factCJF5HOYM4DMP : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogicB6XQEAJICZUX _ _ _ factWURFYKNVL554 factXHRH4IJ4M6QZ (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem factBZ6KLZQAS5QG : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem factX7CGU5TM5ABT : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogicBTI3WTX5LYSO _ _ fact5X55OSTYJJVY (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem factNJUNQZ2YFFGK : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ fact2DZNHHLSYH3Y (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem factXADWT2GUID4E : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact3I7WSCRIXY7S : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem factYRVPQ3QFTO2H : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem factCQRCTFN4WQS2 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem factUWJ5QALIGAHT : CompactSpace Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRVPQ3QFTO2H factCQRCTFN4WQS2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact6KX7BNVQRFFG : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem factCQR7XACGEEDB : Subsingleton Unit := inferInstance
theorem fact56263QZYBQ4A : DiscreteTopology Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem factMX2RCWVFLGQL : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem factKLZ5NKU754W7 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact7RZSVCYMOY77 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem factMRLWKAAAPLYF : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factXADWT2GUID4E (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem factOLGLR5ZMB4EB : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem factVI2MFZXAHSYN : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic2ONNXVYZFURY _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem factFMB24NQOEDL6 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem factIQA5ETZ4WE6D : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem factG36JZNA7RK5Y : TopologyByExample.PunctiformSpace Unit :=
  propLogicFAPPPUOKIOFK _ _ _ factCQRCTFN4WQS2 factXADWT2GUID4E (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem factOKPNDP4FG3A3 : SecondCountableTopology Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem factJ6SKHGAGWVHS : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact4D5NKS2MQEVE : T0Space Unit :=
  propLogic2ONNXVYZFURY _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (Unit)))
theorem fact3FCIORDIKNBW : T2Space Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem factGXCD5IOTW6PQ : T1Space Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact3FCIORDIKNBW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem factYWKN43VUY37S : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic2ONNXVYZFURY _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact6RO6MRN2JPXT : TotallyDisconnectedSpace Unit :=
  propLogicVXPYTCAQVOBL _ _ _ factUWJ5QALIGAHT factG36JZNA7RK5Y (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact4WSYKLXBZIHL : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem factXKGAJDMB4VGW : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factBOUAPUXFDJCB : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem factVYSCROMUNY7X : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem factP4GEKBKPIQH4 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem factGA2W32FWTYA4 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact4SQWIXIYUABC : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factVYSCROMUNY7X factP4GEKBKPIQH4 factGA2W32FWTYA4 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factPVIOK2PCUB2S : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem factOPB4EI3TOZ66 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem factDE4FV4DAZ443 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factOPB4EI3TOZ66 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factOWQD2UW4V7ER : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factDE4FV4DAZ443 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factKBFQWTC7Y2IS : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact3NJMOD33LRSJ : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factUOF42N37FY5Z : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h711 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h711
theorem factA32YXRXOM3BS : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h712 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicBTI3WTX5LYSO _ _ factUOF42N37FY5Z (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factIOEO3TVNVT5J : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicVDM227JSYIR7 _ _ _ _ fact4WSYKLXBZIHL fact3NJMOD33LRSJ factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factG3SJC4XOMEJJ : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factANICPWYD6OPJ : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factG3SJC4XOMEJJ (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factJUEEDXPLXSWP : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLTJYJWAOQKXH : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h721 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h720 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) factKBFQWTC7Y2IS factJUEEDXPLXSWP h721
  exact h720
theorem factKQ7V5K6DEPVM : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLTJYJWAOQKXH (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factDT3LUYZLND3I : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factBOUAPUXFDJCB (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact3N6SY4P5KWF6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHXGCY2TARWSJ _ _ _ factG3SJC4XOMEJJ factDT3LUYZLND3I (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factATVEAUPQCQXY : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKBFQWTC7Y2IS factJUEEDXPLXSWP (fun _ _ ↦ «conditional_rule.go-space-second-countable-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factUQ752RRYFBVT : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factGA2W32FWTYA4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact6ZK5UQVYNU3M : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factOWQD2UW4V7ER factUQ752RRYFBVT factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factTF26X47AWI3S : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogicZAO4KPUPURWI _ _ _ fact4WSYKLXBZIHL factA32YXRXOM3BS (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
theorem factS64TRGGBJP6S : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factPVIOK2PCUB2S (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factVJ6VAE4Z6IGO : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ fact4WSYKLXBZIHL factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factHO7QWCBHZ2VK : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factVJ6VAE4Z6IGO (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact2MTBVXYC5KBK : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factLRERPZQODQUQ : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factG3SJC4XOMEJJ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factJHYHD4ZN2KDD : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.OpenRigidDendrite) :=
  propLogic2ONNXVYZFURY _ _ factOPB4EI3TOZ66 (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factU3RVIWOTOW3R : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJHYHD4ZN2KDD factATVEAUPQCQXY (fun _ h2 ↦ «conditional_rule.totally-disconnected-weakly-contractible-implies-go-space» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
theorem factY42TUINYXXL3 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factU3RVIWOTOW3R (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem factPI2Q42V52REO : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factTVNPMGDMDN6V : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factTFTEAY4XJBH7 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factPI2Q42V52REO (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5GTO63DFULGW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factTVNPMGDMDN6V factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factVRBLL2DX3FKH : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact2MRZEV6WOUVR : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factJCCGHPON2GYX : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2MRZEV6WOUVR (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factW4DFJAFFH6QC : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factWKQE63PPPEZY : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factW4DFJAFFH6QC factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factB5MH4FFS4CP4 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem factT4Z4TXHAOYZD : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ fact5GTO63DFULGW factJCCGHPON2GYX factVRBLL2DX3FKH factWKQE63PPPEZY factB5MH4FFS4CP4 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factJIVPLNBNMPM2 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem factF5BJP6JX5D2B : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJIVPLNBNMPM2 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factKXHMVX5IPEQZ : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem factWYU3IXPJXOVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem factC3UABDIBKZO6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factKXHMVX5IPEQZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factJNINGMKO2W4N : TopologyByExample.OpenOrbitsSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factJIVPLNBNMPM2 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact4Z7EKAG5PJZ3 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact5GTO63DFULGW factT4Z4TXHAOYZD (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factRSRWZJONZ46K : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factKXHMVX5IPEQZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factQTAAXH45RBMA : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem factPADHTZG5TW3M : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQTAAXH45RBMA (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factSV5XQVAVPYCR : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factF43IHOCOTB66 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWYU3IXPJXOVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factIIBV5QUCXVLR : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factF43IHOCOTB66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factT575B5UAXTUT : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem factGSPP4FJW4EBX : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factT575B5UAXTUT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem factSYIHSXRXKQKS : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
theorem factVB3OQEJ4QTZB : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogicNXLAYIACK4BU _ _ _ factGSPP4FJW4EBX factSYIHSXRXKQKS (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
theorem factRVAMTTVJRMPG : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem factLHNDMJ4TZGKV : ¬(LocallyCompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factWFSVJVDHXO6M : ¬(AlexandrovDiscrete ℚ) :=
  propLogicHSOW4744KAQM _ _ factLHNDMJ4TZGKV (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem factTHHTKWQCMWS4 : ¬(CompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factMRH5ZYG2GP5W : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact6IHJRHSCIEXM : CompletelyRegularSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factT575B5UAXTUT (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem factPTULVT4EMLJ2 : Countable ℚ := inferInstance
theorem factNDGUE3DKGF5B : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
theorem fact2YZ2OCMPAORA : ¬(DiscreteTopology ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem factFZLFXRBMOZVK : ¬(Finite ℚ) :=
  propLogicBTI3WTX5LYSO _ _ factMRH5ZYG2GP5W (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact7EQINWRP472L : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogicBTI3WTX5LYSO _ _ factNDGUE3DKGF5B (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
theorem factWEGJ4443DYAA : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factGSPP4FJW4EBX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact5LPXRI2PJLQO : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factWEGJ4443DYAA (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
theorem fact4H27NW7CKQTJ : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem factHV5EBVTKVIGZ : FirstCountableTopology ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem factFBRNOJCSJBAO : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h807 : Nonempty ℚ := inferInstance
  exact h807
theorem factCDECTRKX3ABQ : ¬(Subsingleton ℚ) :=
  have _h808 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicBTI3WTX5LYSO _ _ factFBRNOJCSJBAO (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem factW6TLUGK3QQ6P : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogicZZGHTQPGM6GV _ _ _ factT575B5UAXTUT factCDECTRKX3ABQ (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
theorem factW3XJIAIIZI3E : ZeroDimensionalSpace ℚ :=
  propLogicIRMZMUXRMMDI _ _ _ factPTULVT4EMLJ2 fact6IHJRHSCIEXM (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem factVIZ4LUZ36OJC : ¬(LocallyConnectedSpace ℚ) :=
  propLogic4UB2S7LKD7V7 _ _ _ factW3XJIAIIZI3E factWFSVJVDHXO6M (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem factP34UYUP44HC3 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem factCAS2FOGCFRA2 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factP34UYUP44HC3 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem factTRGBMFEKJIF7 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogicBTI3WTX5LYSO _ _ factMRH5ZYG2GP5W (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
theorem factCZGV3FIIUJKG : SecondCountableTopology ℚ :=
  propLogicVXPYTCAQVOBL _ _ _ factPTULVT4EMLJ2 factHV5EBVTKVIGZ (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem factE5SETYVESSJA : TopologicalSpace.SeparableSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factPTULVT4EMLJ2 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem factSBGRYH22XIHE : T2Space ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact4SCEPGJRVRKA : T1Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem factIOM4M4HLG6WU : T0Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4SCEPGJRVRKA (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem factPEBLRJH7LR34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factVB3OQEJ4QTZB («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
theorem fact3AKF6VV4SQW2 : CompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
theorem factKP2LYYOEKYBM : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factMRH5ZYG2GP5W («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
theorem factSWELPNVOAP3U : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h836 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem factGZU7XC7OOFG4 : Countable (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ factPTULVT4EMLJ2 («conditional_rule.open-extension-countable» (X := (ℚ)))
theorem factD2NF3WVVOWSP : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factNDGUE3DKGF5B («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
theorem factCRTZ4OLCFWPG : ¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ)) :=
  have _h843 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem factPPA7Q463OKXJ : ¬(Finite (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factFZLFXRBMOZVK («conditional_rule.open-extension-finite» (X := (ℚ)))
theorem factMKX3DZJZH2HN : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ fact7EQINWRP472L («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
theorem factRWKLUTZMIGRK : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ fact5LPXRI2PJLQO («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
theorem factBCUPWVZCLQET : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenExtension ℚ)) :=
  have _h852 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogic65OWCPMFE6TS _ _ factFBRNOJCSJBAO («conditional_rule.open-extension-has-isolated-point» (X := (ℚ)))
theorem factCTO5XLHYKVY6 : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
theorem factN42FS2TFDE5C : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factVIZ4LUZ36OJC («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem factUK5OJ2ZUWPLS : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h859 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem factNN73FJAYM26H : ¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ)) :=
  have _h862 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
theorem factQL6XKASOJGI3 : SecondCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ factCZGV3FIIUJKG («conditional_rule.open-extension-second-countable» (X := (ℚ)))
theorem factYDUAXTKKHYNL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factNN73FJAYM26H (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenExtension ℚ)))
theorem factENNFTIYRK4HG : T0Space (TopologyByExample.OpenExtension ℚ) :=
  propLogicKYWSBY647C7G _ _ factIOM4M4HLG6WU («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem factKYXBGPYB3NBG : ¬(T1Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h871 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem factGYVFI67YXR6J : ¬(T2Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h874 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem factMNYSKP6CXG5B : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factSYIHSXRXKQKS («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factMZ2LXXFHRAEG : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem factQWG33HFA5PGD : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem factJ2ITZT25VVIK : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogicNXLAYIACK4BU _ _ _ factMZ2LXXFHRAEG factQWG33HFA5PGD (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem factTM3LCZSLVVYA : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem factEBUKQLY4W6LC : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factGL3NJRTX2I7V : PreconnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNJHBFIV6BQT5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact76ZQ45LKNPGV : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h886 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h886
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h887 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem factI23W3EFZM5RH : ¬(Countable ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem factIFUZKMYVQ2NW : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact7XPW3ZPNTAOP : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factIFUZKMYVQ2NW (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem factD5LK6GJUC3HW : TopologyByExample.LocalHomotopy.WeakContractible (ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact76ZQ45LKNPGV (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (ℝ)))
theorem factYLQKHMK7F6J3 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogicNA4FZDH3CX7X _ _ _ fact7XPW3ZPNTAOP factD5LK6GJUC3HW (fun _ h2 ↦ «conditional_rule.open-orbits-weakly-contractible-implies-finitely-many-orbits» (X := (ℝ)) (h2 := h2))
theorem factNBOD5V3M76RA : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYLQKHMK7F6J3 factI23W3EFZM5RH (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (ℝ)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factGL3NJRTX2I7V factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact3HSLZOPX4KLE : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem factEHXG6KG7HX76 : ¬(Finite ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factORBRTPO755C3 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem factDFQWE6BEEUNS : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogicHSOW4744KAQM _ _ factQWG33HFA5PGD (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem factJBDAY6ADIMF2 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factEBUKQLY4W6LC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact6YMX73T23BJ4 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact35ERTFUR3A7U : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogicSBP4YBKOUWC6 _ _ _ fact3HSLZOPX4KLE fact6YMX73T23BJ4 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factN6XS3NTYFNIT : T0Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem factNL6WZINCSBOQ : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ fact6YMX73T23BJ4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact5NAPMU2TGSHO : ¬(TotallySeparatedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factNL6WZINCSBOQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem factGSK2PYNYINPS : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) := TopologyByExample.HomeoGroups.rightOrderNat_rigid
theorem factVUS2JXEP5C2Q : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factGSK2PYNYINPS (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
theorem factGB6BF22JA3CJ : AlexandrovDiscrete (Topology.WithUpper ℕ) := TopologyByExample.RightOrderSourceRepresentatives.naturals_alexandrov
theorem factSJRFNIWE5RTV : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h922 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h922
  have h923 : Countable ℕ := inferInstance
  let : Countable ℕ := h923
  have h924 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h922
    let h_countable := h923
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h922
    let h_countable := h923
    let h_countable_cofinal := h924
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionRNG5JAPE2NLA : Nonempty (Topology.WithUpper ℕ) := by
  have h926 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h927 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h926
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h927
  have h925 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h926
    let h_nonempty := h927
    exact (inferInstance))
  exact h925
theorem factRYVHTIDV43CF : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h928 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicHSOW4744KAQM _ _ factSJRFNIWE5RTV (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem factE6JDVBMRUZZL : CompactSpace (Topology.WithUpper ℕ) :=
  have h931 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h931
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem factEOTKRTHPXSIE : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factGSK2PYNYINPS (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕ)))
theorem factEV3BXETUIYFE : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2ONNXVYZFURY _ _ factE6JDVBMRUZZL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact6P5ZQLGUIJRA : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogicHXGCY2TARWSJ _ _ _ factEV3BXETUIYFE factRYVHTIDV43CF (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem factANESE6XELUI2 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact6P5ZQLGUIJRA (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem factG53ZYRBW6B3R : Countable (Topology.WithUpper ℕ) :=
  have h941 : Countable ℕ := inferInstance
  let : Countable ℕ := h941
  (by
    let X := ℕ
    let h_countable := h941
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem factACBSICKPYI5M : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem factTS3VGRYKRB63 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factGSK2PYNYINPS (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
theorem factO4F3HPVC3DI7 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTS3VGRYKRB63 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕ)))
theorem factEP43X7FUS7WX : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factACBSICKPYI5M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem factCBIGCUGCEZEU : ¬(Finite (Topology.WithUpper ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factRYVHTIDV43CF (fun _ ↦ «conditional_rule.finite-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact4SQXT4WFTJOB : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogicHXGCY2TARWSJ _ _ _ factTS3VGRYKRB63 factCBIGCUGCEZEU (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕ)))
theorem factYTDJPYYOMJAV : FirstCountableTopology (Topology.WithUpper ℕ) :=
  have h953 : Countable ℕ := inferInstance
  let : Countable ℕ := h953
  have h954 : ∀ x : ℕ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕ
    let h_countable := h953
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_countable := h953
    let h_countable_cofinal_below := h954
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem factB3BM5OBHFZXW : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕ)) :=
  propLogicHSOW4744KAQM _ _ factSJRFNIWE5RTV (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem factPR4KETLXP3PA : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem factF6UP5RU3TGNG : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h960 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h960
  (by
    let X := ℕ
    let h_nontrivial := h960
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem factZKXEGNCDF6AW : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ) :=
  propLogicZAO4KPUPURWI _ _ _ factGSK2PYNYINPS factF6UP5RU3TGNG (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)) (h2 := h2))
theorem factEV2PO72I4N7H : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2ONNXVYZFURY _ _ factPR4KETLXP3PA (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact6J6AB4EJOSYN : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factO3GSDPLUBREB : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6J6AB4EJOSYN factF6UP5RU3TGNG (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem factTEVDMO5WI4FO : TopologicalSpace.NoetherianSpace (Topology.WithUpper ℕ) := TopologyByExample.NoetherianValues.upper ℕ
theorem factBBR4G4JA6KTF : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factTEVDMO5WI4FO (fun _ ↦ «conditional_rule.noetherian-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem factDTRVG5C5L56X : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factEV2PO72I4N7H factF6UP5RU3TGNG (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem factZ5MJHZ4BVFKG : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ)) :=
  propLogicHSOW4744KAQM _ _ factDTRVG5C5L56X (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem factOBPQDXOOEFL7 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogicPO62FX7M2V75 _ _ _ factGSK2PYNYINPS factF6UP5RU3TGNG (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem factRZWHITGI7DSG : SecondCountableTopology (Topology.WithUpper ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ factG53ZYRBW6B3R factYTDJPYYOMJAV (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕ)))
theorem factVYTWD7DD2G2Q : ¬(TopologyByExample.SemiregularSpace (Topology.WithUpper ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factEV2PO72I4N7H factO3GSDPLUBREB (fun _ _ ↦ «conditional_rule.hyperconnected-semiregular-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem factDXAEVN2CUJIK : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factOBPQDXOOEFL7 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
theorem factP4GFTUJCGUGC : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factGB6BF22JA3CJ factEP43X7FUS7WX (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem factDDGRKHXCHTX2 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic2ONNXVYZFURY _ _ factTS3VGRYKRB63 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕ)))
theorem factYQBSQFWHFF4H : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogicHXGCY2TARWSJ _ _ _ factBBR4G4JA6KTF factEP43X7FUS7WX (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem factWPCRQSQVQBHS : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
theorem factSLEYVMJ2QO3M : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem factV3E7NIRLOOMK : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem factAN5B66UYSJOE : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factV3E7NIRLOOMK (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem factDZS2KC7PTG32 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factWPCRQSQVQBHS factSLEYVMJ2QO3M factAN5B66UYSJOE (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem factR42KVWQ66O6Q : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem factXDWRLFKVNSMK : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h994 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h994
  have h995 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h994
    exact (inferInstance))
  let : Nonempty ℝ := h995
  have h996 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h996
  have h997 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h998 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h994
    let h_nonempty := h995
    let h_no_bot := h996
    let h_embeds_in_reals := h997
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h994
    let h_nonempty := h995
    let h_no_bot := h996
    let h_embeds_in_reals := h997
    let h_countable_coinitial := h998
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem factK7XUF7MAJSRG : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factXDWRLFKVNSMK (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem factIWY5P3HZGW6S : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
theorem factC7N2VXVCDR3M : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factWPCRQSQVQBHS factIWY5P3HZGW6S (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (Topology.WithUpper ℝ)))
theorem factABS5BHNXWIHW : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h1006 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h1006
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact3VUWXHM63GB6 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factABS5BHNXWIHW (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
theorem factLS2MJUCHOAE2 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h1010 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1010
  have h1011 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1010
    exact (inferInstance))
  let : Nonempty ℝ := h1011
  have h1012 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1012
  have h1013 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1014 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1010
    let h_nonempty := h1011
    let h_no_bot := h1012
    let h_embeds_in_reals := h1013
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1010
    let h_nonempty := h1011
    let h_no_bot := h1012
    let h_embeds_in_reals := h1013
    let h_countable_coinitial := h1014
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem factIGPO6CKJSUWX : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factLS2MJUCHOAE2 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem factTTGFUPOYUYHE : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3VUWXHM63GB6 factIGPO6CKJSUWX (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem factEVIIXEJVXUS7 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factTTGFUPOYUYHE (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
theorem factGSLUVIOY5NUZ : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factR42KVWQ66O6Q (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem factFV5SE2EGMXCQ : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factGSLUVIOY5NUZ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem factED24NTOQSV4F : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
theorem factU6CM7IEVFVL6 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factWPCRQSQVQBHS (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
theorem factII7YPOEYUQ5R : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogicILAKSUV5ZV37 _ _ _ factU6CM7IEVFVL6 factFV5SE2EGMXCQ (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
theorem factB7MHTXPUJAPV : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic7P4VMALEVM6E _ _ _ factII7YPOEYUQ5R factED24NTOQSV4F (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem factBFT64GLKRB5G : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factED24NTOQSV4F (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem factIEYKZECLCKKP : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
theorem factKOQPN7PS3MOW : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factIEYKZECLCKKP (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
theorem factEEEWST2QQGFR : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factII7YPOEYUQ5R (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
theorem factS43S4YTBVQCK : ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpper ℝ)) := TopologyByExample.FamilyMainClosures.rightOrderReals_not_hasCountableDispersionSet
theorem factWDAZS2JACO5B : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℝ))) :=
  have h1036 : NoMaxOrder ℝ := inferInstance
  let : NoMaxOrder ℝ := h1036
  have h1037 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1038 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℝ
    let h_no_top := h1036
    let h_embeds_in_reals := h1037
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_no_top := h1036
    let h_embeds_in_reals := h1037
    let h_countable_cofinal := h1038
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
theorem factMTAAV7QTESTO : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factWDAZS2JACO5B (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℝ)))
theorem factOQ7H2VDNE2WE : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem factOK64ZSEB37V4 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOQ7H2VDNE2WE (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem factIBKIGVYICBBC : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h1045 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1045
  (by
    let X := ℝ
    let h_nontrivial := h1045
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem factHL7IKDEP5OUT : ¬(IndiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factSLEYVMJ2QO3M factIBKIGVYICBBC (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem factVRNAYPKKEOUO : TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper ℝ) :=
  have h1048 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1048
  have h1049 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1048
    exact (inferInstance))
  let : Nonempty ℝ := h1049
  have h1050 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1051 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1048
    let h_nonempty := h1049
    let h_embeds_in_reals := h1050
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1048
    let h_nonempty := h1049
    let h_embeds_in_reals := h1050
    let h_countable_coinitial := h1051
    exact (TopologyByExample.CoverGames.upper h_countable_coinitial))
theorem factMRHM3M67LAFR : WeaklyLocallyCompactSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem factOGFL34PCBGGL : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMRHM3M67LAFR factC7N2VXVCDR3M (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Topology.WithUpper ℝ)))
theorem fact4AC3UQ5EG2GO : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factV3E7NIRLOOMK (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem factLHO6BLOULP4D : ¬(TopologyByExample.SemiregularSpace (Topology.WithUpper ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factOK64ZSEB37V4 factHL7IKDEP5OUT (fun _ _ ↦ «conditional_rule.hyperconnected-semiregular-implies-indiscrete» (X := (Topology.WithUpper ℝ)))
theorem factXDOWYRJJGPNE : TopologicalSpace.SeparableSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factABS5BHNXWIHW (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpper ℝ)))
theorem factCLEP74RWPPUK : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factVRNAYPKKEOUO factED24NTOQSV4F (fun _ h2 ↦ «conditional_rule.t1-markov-rothberger-implies-countable» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem factGIUPSOBXGW37 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factCLEP74RWPPUK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℝ)))
theorem factWVVGFL5PXPVO : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factS43S4YTBVQCK (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (Topology.WithUpper ℝ)))
theorem factFDPGZ3E24H55 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem factPHJ3POTOXQDZ : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem factJ3UC2RHH7UXC : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem factBHEO7RU42RHV : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem factBFRGLX2EOOJY : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
theorem factMKBUQYRUGJAX : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem factQPQ4FORIZAMK : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem factD4TATKTA5UQ2 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLYBU27RU4FWY : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h1071 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h1070 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) factQPQ4FORIZAMK factD4TATKTA5UQ2 h1071
  exact h1070
theorem factEEO7UPNIHAN2 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factJ3UC2RHH7UXC factMKBUQYRUGJAX factLYBU27RU4FWY (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factTVPPVCXOZJQN : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLYBU27RU4FWY (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factZOR4BNRAW66J : T1Space TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factMKBUQYRUGJAX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem factAXQSEXQ7OBXG : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZOR4BNRAW66J factLYBU27RU4FWY (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem factMAVZJS7AY3QH : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factFDPGZ3E24H55 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem factCDXQKNSJEIR6 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact2PIIKV56KZFK : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ factQPQ4FORIZAMK factD4TATKTA5UQ2 (fun _ _ ↦ «conditional_rule.go-space-second-countable-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem factBNF5MKGZRWIZ : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factBHEO7RU42RHV (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem factVXCSWHPJNGPV : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factMAVZJS7AY3QH factZOR4BNRAW66J factTVPPVCXOZJQN (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem factKUXIFN5RZK33 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factQPQ4FORIZAMK (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem factID4V6FQ3TMB4 : T0Space TopologyByExample.RigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factCDXQKNSJEIR6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem factKGFNC57YATKV : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factPHJ3POTOXQDZ factID4V6FQ3TMB4 factTVPPVCXOZJQN (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact3SVTBKXDWXPY : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidDendrite) :=
  propLogic2ONNXVYZFURY _ _ factBFRGLX2EOOJY (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.RigidDendrite)))
theorem factM4PZJ2ZUL7AE : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3SVTBKXDWXPY fact2PIIKV56KZFK (fun _ h2 ↦ «conditional_rule.totally-disconnected-weakly-contractible-implies-go-space» (X := (TopologyByExample.RigidDendrite)) (h2 := h2))
theorem factRI5SVWIPDNZM : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factM4PZJ2ZUL7AE (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem factFTGRCUCDQOWD : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost
theorem factSTSGGNFX7QDY : Finite Prop := inferInstance
theorem factUZIQASVHBG4V : CompactSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem factZ2JRGUGOX6HL : T0Space Prop := inferInstance
theorem factFZUQTQTVCIBE : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem factJ4FGQELFPHQT : ¬(R0Space Prop) :=
  propLogicPO62FX7M2V75 _ _ _ factZ2JRGUGOX6HL factFZUQTQTVCIBE (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem factJCFVU2YN62Y3 : ¬(RegularSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factJ4FGQELFPHQT (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem factKEIV222I7HGC : ¬(CompletelyRegularSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factJCFVU2YN62Y3 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem factHHZSQ24LGOSU : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem factV2SEGZ6QNXF5 : PreconnectedSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factHHZSQ24LGOSU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem factYNCD7Y6GXI36 : Countable Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem factPMOIWSQCAUFM : ¬(DiscreteTopology Prop) :=
  propLogic5WFBFOOQH3TN _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (Prop)))
theorem factFQAMJXDNJTQR : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (Prop)))
theorem factEW5B27WWMUDV : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem factPHXEGSEB5GX3 : TopologyByExample.VanDouwenDSpace (Prop) := TopologyByExample.ForbiddenTriples.sierpinski_d
theorem factLATXZXZSEMB5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPHXEGSEB5GX3 factFZUQTQTVCIBE (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (Prop)) (h2 := h2))
theorem factFEXNCZSNYLT2 : ¬(IndiscreteTopology Prop) :=
  propLogicHSOW4744KAQM _ _ factLATXZXZSEMB5 (fun _ ↦ «conditional_rule.indiscrete-implies-strongly-2-homogeneous» (X := (Prop)))
theorem factHTMDBATKG7RS : ¬(T2Space Prop) :=
  propLogicBTI3WTX5LYSO _ _ factFZUQTQTVCIBE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact6YMMFVBHY2VP : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factHTMDBATKG7RS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem factVPTWNRAD73TK : TopologyByExample.ScatteredSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (Prop)))
theorem fact3USSQS7RYY4G : ¬(TopologyByExample.SemiregularSpace Prop) :=
  propLogic35ABAMOZBBM3 _ _ _ factEW5B27WWMUDV factFEXNCZSNYLT2 (fun _ _ ↦ «conditional_rule.hyperconnected-semiregular-implies-indiscrete» (X := (Prop)))
theorem factOXEHIDFOABD2 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factJ3UC2RHH7UXC factJ3UC2RHH7UXC («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem factJHXSLHNNIFEL : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factBNF5MKGZRWIZ factBNF5MKGZRWIZ («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem factSUC74I3AR5ZB : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factQPQ4FORIZAMK factQPQ4FORIZAMK («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem factOWAGXQLRBYW5 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factKUXIFN5RZK33 factKUXIFN5RZK33 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact7GFDSKSVWJPT : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factID4V6FQ3TMB4 factID4V6FQ3TMB4 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem factA7O262FVSGHC : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factZOR4BNRAW66J factZOR4BNRAW66J («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem factWHHTYFLZWBOH : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ factMKBUQYRUGJAX factMKBUQYRUGJAX («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
