/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.StandardFortissimoExamples
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidCubeQuotient.Interval
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
public import TopologyByExample.Spaces.SharpLayeredSpace
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableCompactnessLEquivalence
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CpDefinitions
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MiscMoreOrder
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.ReciprocalSubsets
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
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
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TightMore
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private noncomputable abbrev spBKKC4SR6BF7I := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)
private noncomputable abbrev spBNJUIBSIHCUR := (CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)
private noncomputable abbrev spGIA2DMVSNA7K := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev spITKUNEY5CWYR := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev spX23743DY53YG := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)
private noncomputable abbrev spH7USJ5BJSMSL := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
private noncomputable abbrev sp4S42CXKRTLGL := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev spS4DLT6552CX7 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev spPWG5BMOB64FM := (TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)
private noncomputable abbrev spQDLDCG7ZBWAV := (CofiniteTopology ℕ) ⊕ (OnePoint ℕ)
private theorem factUVJGLPYNO6TF : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem factJBBFX4IXERTA : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem factDYNTXUOXV7LY : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem factFFT7ITQKZNCJ : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem factK67UXOVRU4V6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h13 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h13
  have h12 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h13
    exact (inferInstance))
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h15 : Nonempty unitInterval := inferInstance
  exact h15
private theorem factOGCVV3ZLF7BM : TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval) :=
  have _h14 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h16 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFGAWVRMHL4KW _ _ _ _ _ Shared01.factRSWT63ZE73VV Shared01.fact7CFA3XEKTBXX Shared01.fact5JPBM4WDLINM Shared01.factJWK5HB6SLX2M («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem factR7CJN4JG7M3B : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h19 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h20 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared01.factUVHLNSEAZAAW Shared01.factV37E7SMVNWYK («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem factKOVG3CLMMEZW : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factR7CJN4JG7M3B (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem factLMKQKRTVCIJ3 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h26 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h27 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2LYVUGL6KBKU : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared01.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem factYYE47674D5BT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogicYFONIEFLNX4A _ _ _ factLMKQKRTVCIJ3 fact2LYVUGL6KBKU (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact7LOM2OBW47EW : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared01.fact2ITWKRYHGREN («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem factBPEGR4QFPLFH : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogicLWJE4IVQAAPA _ _ _ factLMKQKRTVCIJ3 fact7LOM2OBW47EW (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem factU3225TTW4OYS : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factMBKX3KC6WEL3 Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem factNVN5H6V5U7IA : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared01.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem factTKMH24SLBCCC : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h41 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h42 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicX5PQ4Y4PYM6R _ _ _ _ Shared01.factRSWT63ZE73VV Shared01.fact22KFVVZJBSGR Shared01.factJWK5HB6SLX2M («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem factQRE2YQNN45DX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared01.factYLYQLWGB652H («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem factYRXFCWRMGXLJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic5PTYPNIQKF54 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factDA5EWWZ2Q4L7 Shared01.factT7JRU7IEPCOS Shared01.factRSWT63ZE73VV Shared01.factJWK5HB6SLX2M Shared01.factUN2MJVDYFL6M («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem factBXNIXEHWKHO7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factKOVG3CLMMEZW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact7GKH5ER5KIOP : T1Space (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factJLP57V5TYRIU Shared01.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem factEDPLNWZHZWZS : T2Space (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factSKNEE3JBF5W7 Shared01.factSS6P6ERTSIAR («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact26ZB4I7DBMXB : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem factAPHSBMG2XSTB : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.fact3PQJRGBLGRZY Shared01.factPWAVRZOKONXE («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem factSQBLKJ2QWN3F : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem factFZ6MA62G7M67 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.fact653MRF5ZY6ZJ Shared01.factRUTNTL5GGJM3 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem factPJAPVVLJKCYU : ¬(TopologyByExample.RigidSpace (sp4S42CXKRTLGL)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factIYWGLVPZGCOI («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factZMIISO3PECEO : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4S42CXKRTLGL)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNQLT7OLT2G5I («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factIERCKZ74DKV7 : TopologyByExample.CountableHomeomorphismGroup (sp4S42CXKRTLGL) :=
  propLogicKYWSBY647C7G _ _ Shared01.fact2GQJWAZSM2EO («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factVQIZTXGMIXXI : TopologyByExample.AbelianHomeomorphismGroup (sp4S42CXKRTLGL) :=
  propLogicKYWSBY647C7G _ _ Shared01.factWWVGM5OLRIDM («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factGZZN2X4TVGQJ : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4S42CXKRTLGL)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factWMKASNDA4PTP («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factMU2QGWOP6WZ5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4S42CXKRTLGL)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact3YIV6YFKUHWB («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRY3IVCQJFL3C : Nonempty TopologyByExample.RightOrderIntegers := by
  have h75 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h75
private theorem factNCH7QW54QYYD : ¬(TopologyByExample.HomogeneousSpace (sp4S42CXKRTLGL)) :=
  have _h76 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factHL6SBQNPQ4F3 : T0Space (sp4S42CXKRTLGL) :=
  propLogicKYWSBY647C7G _ _ Shared01.factB7GT73JWASWC («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factUZYEZXCYKM3M : ¬(T1Space (sp4S42CXKRTLGL)) :=
  have _h82 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factMH44JXQ53TZL : ¬(TopologyByExample.BihomogeneousSpace (sp4S42CXKRTLGL)) :=
  propLogicNXLAYIACK4BU _ _ _ factHL6SBQNPQ4F3 factUZYEZXCYKM3M (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4S42CXKRTLGL)))
private theorem factY3ESRBTWBSZI : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4S42CXKRTLGL)) :=
  propLogicBTI3WTX5LYSO _ _ factMH44JXQ53TZL (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4S42CXKRTLGL)))
private theorem fact6FKE4YJGX2GW : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4S42CXKRTLGL)) :=
  propLogicBTI3WTX5LYSO _ _ factNCH7QW54QYYD (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp4S42CXKRTLGL)))
private theorem factU4BELJNXJC4Q : TopologyByExample.FinitelyManyOrbitsSpace (sp4S42CXKRTLGL) :=
  propLogicKYWSBY647C7G _ _ Shared01.fact5SD6HVQIKWQQ («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factWNTK3ZCHYEKP : ¬(TopologyByExample.OpenOrbitsSpace (sp4S42CXKRTLGL)) :=
  have _h92 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factVIG63DW45KNA : TopologyByExample.HomeomorphismFixedPointProperty (sp4S42CXKRTLGL) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factIZ2LRNAVHVFA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4S42CXKRTLGL)) :=
  propLogicBTI3WTX5LYSO _ _ factWNTK3ZCHYEKP (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4S42CXKRTLGL)))
private theorem fact7CVWAPRTEP6A : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4S42CXKRTLGL)) :=
  have _h99 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factVIONF3WSHEOA : ¬(T2Space (sp4S42CXKRTLGL)) :=
  have _h103 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factL6VBDXZG6FOW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4S42CXKRTLGL)) :=
  propLogicNXLAYIACK4BU _ _ _ factHL6SBQNPQ4F3 factVIONF3WSHEOA (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp4S42CXKRTLGL)))
private theorem factXVWNCI27WN3U : ¬(CompactSpace (sp4S42CXKRTLGL)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factHRAXUX5YIX7D («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factIJHEPW2XE3FQ : TopologyByExample.PathPreconnectedSpace (sp4S42CXKRTLGL) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factF3SNHHYOP7Q4 : PreconnectedSpace (sp4S42CXKRTLGL) :=
  propLogicOVQ5B3QYRHE2 _ _ factIJHEPW2XE3FQ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4S42CXKRTLGL)))
private theorem factQDWJXACU4W7M : ¬(TopologicalSpace.MetrizableSpace (sp4S42CXKRTLGL)) :=
  propLogicHSOW4744KAQM _ _ factVIONF3WSHEOA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp4S42CXKRTLGL)))
private theorem factJ7XSCKN3BIPV : ¬(ZeroDimensionalSpace (sp4S42CXKRTLGL)) :=
  have _h116 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact3O2BDCWPRG43 : ¬(DiscreteTopology (sp4S42CXKRTLGL)) :=
  propLogicHSOW4744KAQM _ _ factJ7XSCKN3BIPV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp4S42CXKRTLGL)))
private theorem factPN63RFF5VRT2 : ¬(Finite (sp4S42CXKRTLGL)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factO7FOLWBN6ENG («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factGO5TDBFEQ4GI : ¬(TopologyByExample.RigidSpace (spS4DLT6552CX7)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factIYWGLVPZGCOI («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factRUJ3ZBP7SO5Z : ¬(TopologyByExample.FiniteHomeomorphismGroup (spS4DLT6552CX7)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNQLT7OLT2G5I («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factPMOTDSZJ6PSS : TopologyByExample.CountableHomeomorphismGroup (spS4DLT6552CX7) :=
  propLogicKYWSBY647C7G _ _ Shared01.fact2GQJWAZSM2EO («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factO4H6B6FYTDHT : TopologyByExample.AbelianHomeomorphismGroup (spS4DLT6552CX7) :=
  propLogicKYWSBY647C7G _ _ Shared01.factWWVGM5OLRIDM («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factABEIIKPXB5OQ : ¬(TopologyByExample.TorsionHomeomorphismGroup (spS4DLT6552CX7)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factWMKASNDA4PTP («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factH7STCXXDQTH5 : ¬(TopologyByExample.CompactOpenHomeoGroup (spS4DLT6552CX7)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact3YIV6YFKUHWB («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factG63DCWAHW3YE : ¬(TopologyByExample.HomogeneousSpace (spS4DLT6552CX7)) :=
  have _h134 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factFFICHA6AUOJW : T0Space (spS4DLT6552CX7) :=
  propLogicKYWSBY647C7G _ _ Shared01.factB7GT73JWASWC («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact2SL22MZLW3GK : ¬(T1Space (spS4DLT6552CX7)) :=
  have _h140 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact3VLLPAM4B275 : ¬(TopologyByExample.BihomogeneousSpace (spS4DLT6552CX7)) :=
  propLogicNXLAYIACK4BU _ _ _ factFFICHA6AUOJW fact2SL22MZLW3GK (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spS4DLT6552CX7)))
private theorem factFXXUWPH6I2WD : ¬(TopologyByExample.SemiregularSpace (spS4DLT6552CX7)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factVX3EP7A72DFW («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factPI5UZOJZZMEO : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spS4DLT6552CX7)) :=
  propLogicMOXRQAPASZVF _ _ _ fact2SL22MZLW3GK factFXXUWPH6I2WD (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spS4DLT6552CX7)) (h2 := h2))
private theorem factJYFUHZJQBPU5 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spS4DLT6552CX7)) :=
  propLogicBTI3WTX5LYSO _ _ factG63DCWAHW3YE (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spS4DLT6552CX7)))
private theorem factF5LIWE33XNEY : TopologyByExample.FinitelyManyOrbitsSpace (spS4DLT6552CX7) :=
  propLogicKYWSBY647C7G _ _ Shared01.fact5SD6HVQIKWQQ («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factDFL3CQUQOFSN : ¬(TopologyByExample.OpenOrbitsSpace (spS4DLT6552CX7)) :=
  have _h152 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factLAKCEW5FYKEA : TopologyByExample.HomeomorphismFixedPointProperty (spS4DLT6552CX7) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factQFWGEUPRSWWL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spS4DLT6552CX7)) :=
  propLogicBTI3WTX5LYSO _ _ factDFL3CQUQOFSN (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spS4DLT6552CX7)))
private theorem factOEAXJRJPYFB5 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic2ONNXVYZFURY _ _ Shared01.factWZ2BPUSJCDT2 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact6VWZQMU4B3KE : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spS4DLT6552CX7)) :=
  have _h161 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicQA3ETDHLA3MO _ _ factOEAXJRJPYFB5 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factUDM5YDJ2YTMP : ¬(CompletelyRegularSpace (spS4DLT6552CX7)) :=
  have _h165 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact34I2C4QJ52PM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spS4DLT6552CX7)) :=
  propLogicHSOW4744KAQM _ _ factUDM5YDJ2YTMP (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spS4DLT6552CX7)))
private theorem factWASOPCNY4S73 : ¬(T2Space (spS4DLT6552CX7)) :=
  have _h169 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factV57ZJMZMMMFA : CompactSpace (spS4DLT6552CX7) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factPR3JJMHK6PJA : PreconnectedSpace (spS4DLT6552CX7) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factBUWN5UODIR26 : ¬(TopologicalSpace.MetrizableSpace (spS4DLT6552CX7)) :=
  have _h176 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factQR3NL7IWTDTO : ¬(DiscreteTopology (spS4DLT6552CX7)) :=
  have _h179 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factWDPP6TLBMAQA : ¬(Finite (spS4DLT6552CX7)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factO7FOLWBN6ENG («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factXUO7HK4QIRXI : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.factB7GT73JWASWC Shared01.fact7VT7ZTXDM3YF (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factWCHMJ5QUSPIX : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogicBTI3WTX5LYSO _ _ factXUO7HK4QIRXI (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factZOPUXOIX444Q : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
private theorem fact6ZV3CZ7MFARG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared01.factZEUS3VS4M4W5 Shared01.fact3YIV6YFKUHWB (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42ZW6AGZULL7 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h190 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h189 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7P4VMALEVM6E (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factIO3Y4VNXLIKJ Shared01.fact54MAI3LKEJGR h190
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5NSYF5R4Z6BP : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h192 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h191 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact42ZW6AGZULL7 h192
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7W3XZCW7GJFE : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h195 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h194 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact54MAI3LKEJGR h195
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGJG3TZJZ6MSC : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h196 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h193 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicNDFIW4KYMVYV (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factIO3Y4VNXLIKJ fact7W3XZCW7GJFE h196
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXVWIPYMPWY7N : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h198 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h197 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicDRNRPNYXGKFJ (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factIO3Y4VNXLIKJ Shared01.factMNYLECT6UHUE Shared01.factBZWODSYGUMSS h198
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7ANK7WXQC7HX : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h200 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h199 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicIILMPSK7RW6E (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ Shared01.factBZWODSYGUMSS h200
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHPCUB4P3GTYH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h202 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicNDFIW4KYMVYV (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factIO3Y4VNXLIKJ Shared01.factKJPFKHJNOJMN h202
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4USDEK3H362D : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h204 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h203 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic35ABAMOZBBM3 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factJEVVHKOKX6MI fact7W3XZCW7GJFE h204
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2ENH3QQB5665 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h207 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact3IJKEGW572D6 h207
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIZH7QU7VBNJY : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h208 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h205 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact2ENH3QQB5665 h208
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ2OG5U6Z4SJI : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h210 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h209 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact72N4Z2IDKFW4 h210
  exact h209
private theorem factR6AALGKHZ5UC : ¬(TopologyByExample.RigidSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.alexandroff-duplicate-rigid» (X := (ℕ → Bool)))
private theorem factRFNZ6P5CDZ6G : ¬(TopologyByExample.RigidSpace (spGIA2DMVSNA7K)) :=
  propLogicNACS6WE5I6RT _ _ _ factR6AALGKHZ5UC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factM4Y4AWY37JCZ : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factJNZQUIQNP5H4 («conditional_rule.alexandroff-duplicate-finite-homeomorphism-group» (X := (ℕ → Bool)))
private theorem factEIXODZXBBPOR : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGIA2DMVSNA7K)) :=
  propLogicNACS6WE5I6RT _ _ _ factM4Y4AWY37JCZ («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factEZ2IDI5ZZW3G : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factQD4XOBC7PB3Y («conditional_rule.alexandroff-duplicate-countable-homeomorphism-group» (X := (ℕ → Bool)))
private theorem factJSDWGKUYSDMQ : ¬(TopologyByExample.CountableHomeomorphismGroup (spGIA2DMVSNA7K)) :=
  propLogicNACS6WE5I6RT _ _ _ factEZ2IDI5ZZW3G («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factWTBD7CP42I7H : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factCUE3PJ65QAKL («conditional_rule.alexandroff-duplicate-abelian-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact5T5OUQNIZHTZ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spGIA2DMVSNA7K)) :=
  propLogicNACS6WE5I6RT _ _ _ factWTBD7CP42I7H («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factRFJV3JSJTKRG : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factNB64YOUWEL55 («conditional_rule.alexandroff-duplicate-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem factH243WUHX6YQO : ¬(TopologyByExample.TorsionHomeomorphismGroup (spGIA2DMVSNA7K)) :=
  propLogicNACS6WE5I6RT _ _ _ factRFJV3JSJTKRG («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact5UVOTNMRHKVM : ¬(TopologyByExample.CompactOpenHomeoGroup (spGIA2DMVSNA7K)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact3YIV6YFKUHWB («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact7PW7ETNMQEEZ : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factY4JKAKQJQ4AV («conditional_rule.alexandroff-duplicate-totally-disconnected» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKP4MDLPLBWKL : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h236 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionG6M5C522J4GN : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h238 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h238
private theorem factLMFLBZDNJZVW : ¬(TopologyByExample.HomogeneousSpace (spGIA2DMVSNA7K)) :=
  have _h237 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h239 : Nontrivial TopologyByExample.RightOrderIntegers := conditionG6M5C522J4GN
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ fact7PW7ETNMQEEZ Shared01.factTEDZYHMKBGX3 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factFLS4SVQPWRRB : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factXKCA2SNCBRKI («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → Bool)))
private theorem factMMYY7B4PS7LZ : T0Space (spGIA2DMVSNA7K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFLS4SVQPWRRB Shared01.factB7GT73JWASWC («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factWF4TDCJSAUY5 : ¬(T1Space (spGIA2DMVSNA7K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7VT7ZTXDM3YF («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factT3T27JILDONP : ¬(TopologyByExample.BihomogeneousSpace (spGIA2DMVSNA7K)) :=
  propLogicNXLAYIACK4BU _ _ _ factMMYY7B4PS7LZ factWF4TDCJSAUY5 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spGIA2DMVSNA7K)))
private theorem factN7T6LWEL4CFX : ¬(TopologyByExample.SemiregularSpace (spGIA2DMVSNA7K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVX3EP7A72DFW («conditional_rule.sum-semiregular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factY2TO76KM3ARR : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGIA2DMVSNA7K)) :=
  propLogicMOXRQAPASZVF _ _ _ factWF4TDCJSAUY5 factN7T6LWEL4CFX (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spGIA2DMVSNA7K)) (h2 := h2))
private theorem fact7N55Z5TUQSNZ : ¬(PreconnectedSpace (spGIA2DMVSNA7K)) :=
  have _h255 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h256 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factHLPXPCFROUO4 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.alexandroff-duplicate-discrete» (X := (ℕ → Bool)))
private theorem factKHUJALIU73T6 : ¬(DiscreteTopology (spGIA2DMVSNA7K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHLPXPCFROUO4 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factPG5QUTG5XACR : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGIA2DMVSNA7K)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact7N55Z5TUQSNZ factKHUJALIU73T6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spGIA2DMVSNA7K)) (h2 := h2))
private theorem factWMJVCSNCK3F6 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact3BELMNYEYRYN (fun _ ↦ «conditional_rule.alexandroff-duplicate-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem factZDNFT43MX2EO : TopologyByExample.FinitelyManyOrbitsSpace (spGIA2DMVSNA7K) :=
  propLogicNA4FZDH3CX7X _ _ _ factWMJVCSNCK3F6 Shared01.fact5SD6HVQIKWQQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factIOBCSS7EZQXU : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicT7T5LXDE5WUS _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factM6MNJHGZ2VKI («conditional_rule.alexandroff-duplicate-open-orbits» (X := (ℕ → Bool)))
private theorem factA7VA2XOQBU3D : ¬(TopologyByExample.OpenOrbitsSpace (spGIA2DMVSNA7K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIOBCSS7EZQXU («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factCGS7U3WEJAK3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factXMEK3QJDUOQB («conditional_rule.alexandroff-duplicate-homeomorphism-fixed-point-property» (X := (ℕ → Bool)))
private theorem factRVUTEKBPXTDQ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spGIA2DMVSNA7K)) :=
  propLogic6XSIBGJM5SVG _ _ _ factCGS7U3WEJAK3 Shared01.factAPPI3QHSIYZY («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factB72XALDKEVBX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIOBCSS7EZQXU (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact62DKNFJ6MF44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGIA2DMVSNA7K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factB72XALDKEVBX («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact3J6L3TXIJNFU : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
private theorem factCXZM6464L3HT : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact3ISFZ3G5VZT3 : ¬(TopologicalSpace.SeparableSpace (spGIA2DMVSNA7K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCXZM6464L3HT («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factLBJ34MGTJEXQ : TopologyByExample.CountableDenseHomogeneousSpace (spGIA2DMVSNA7K) :=
  propLogicCMPIRBUYC3IY _ _ fact3ISFZ3G5VZT3 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spGIA2DMVSNA7K)) (h1 := h1))
private theorem factGQGWOWSTYRMX : ¬(CompletelyRegularSpace (spGIA2DMVSNA7K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCCYZ2FND2LAO («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factZWHCDTM3JWBZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGIA2DMVSNA7K)) :=
  propLogicHSOW4744KAQM _ _ factGQGWOWSTYRMX (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spGIA2DMVSNA7K)))
private theorem factC5OZ2N2BBLQ2 : ¬(T2Space (spGIA2DMVSNA7K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factL3NYZXRXNYJP («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factOFSRFKTPSK2B : ¬(CompactSpace (spGIA2DMVSNA7K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHRAXUX5YIX7D («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact67M2YIJSVZ5N : LindelofSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factBT7MKTLRPNFQ (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
private theorem factKARI2OJD7JQ6 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ fact67M2YIJSVZ5N («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
private theorem factQSNBNAICVQZC : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factKARI2OJD7JQ6 factCXZM6464L3HT (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factSZ7DI6VKT35R : ¬(TopologicalSpace.MetrizableSpace (spGIA2DMVSNA7K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factUWVUJGGAAPKC : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
private theorem factNR2KNRG3F3L5 : ¬(Finite (spGIA2DMVSNA7K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factSVIBL5AXG2ZJ : ¬(TopologyByExample.RigidSpace (spITKUNEY5CWYR)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factR6AALGKHZ5UC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factB3OOKY2KXGFI : ¬(TopologyByExample.FiniteHomeomorphismGroup (spITKUNEY5CWYR)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factM4Y4AWY37JCZ («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factQLV6X22RUPQV : ¬(TopologyByExample.CountableHomeomorphismGroup (spITKUNEY5CWYR)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factEZ2IDI5ZZW3G («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factJRDCVADVXBII : ¬(TopologyByExample.AbelianHomeomorphismGroup (spITKUNEY5CWYR)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factWTBD7CP42I7H («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factLT33QWUYWTLK : ¬(TopologyByExample.TorsionHomeomorphismGroup (spITKUNEY5CWYR)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factRFJV3JSJTKRG («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact6EQQNG2OQ3DL : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factD66FVHDWD7OV («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
private theorem factMTUEYHXTSV3W : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factE6LKLEVN3DST («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
private theorem fact2POME4IA2N3K : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact6EQQNG2OQ3DL factMTUEYHXTSV3W (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionV6Z5A7AKJSVN : Nontrivial TopologyByExample.FourPointCrown := by
  have h322 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h322
private theorem factWUPS3DKWM5PL : TopologyByExample.CompactOpenHomeoGroup (spITKUNEY5CWYR) :=
  have _h323 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h324 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factNHK25I5ZVUSG fact7PW7ETNMQEEZ Shared01.factYGHIXWDPNMXY fact2POME4IA2N3K («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact3NN5LSOYXXWK : ¬(TopologyByExample.HomogeneousSpace (spITKUNEY5CWYR)) :=
  have _h327 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h328 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG fact7PW7ETNMQEEZ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factY7G4LLUCEZCN : T0Space (spITKUNEY5CWYR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXHRH4IJ4M6QZ factFLS4SVQPWRRB («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factIBJ6LMCBX45G : ¬(T1Space (spITKUNEY5CWYR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factB7XG3BJ2HK2U : ¬(TopologyByExample.BihomogeneousSpace (spITKUNEY5CWYR)) :=
  propLogicNXLAYIACK4BU _ _ _ factY7G4LLUCEZCN factIBJ6LMCBX45G (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spITKUNEY5CWYR)))
private theorem fact7KTW4GEQSPSR : ¬(TopologyByExample.SemiregularSpace (spITKUNEY5CWYR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factIOXQH3456ZR5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spITKUNEY5CWYR)) :=
  propLogicMOXRQAPASZVF _ _ _ factIBJ6LMCBX45G fact7KTW4GEQSPSR (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spITKUNEY5CWYR)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionT2MQL6PXSS4D : Nonempty TopologyByExample.FourPointCrown := by
  have h342 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h342
private theorem factF2LXY2DQ4EOP : ¬(PreconnectedSpace (spITKUNEY5CWYR)) :=
  have _h343 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h344 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factCIETC6MVFUQD : ¬(DiscreteTopology (spITKUNEY5CWYR)) :=
  propLogicEORSNBC7IGRK _ _ _ factHLPXPCFROUO4 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factTAUCIFCPYXBW : ¬(TopologyByExample.UniquelyHomogeneousSpace (spITKUNEY5CWYR)) :=
  propLogicLWJE4IVQAAPA _ _ _ factF2LXY2DQ4EOP factCIETC6MVFUQD (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spITKUNEY5CWYR)) (h2 := h2))
private theorem factKPYJCJL3YOAM : TopologyByExample.FinitelyManyOrbitsSpace (spITKUNEY5CWYR) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factL2OVGAPPLGFR factWMJVCSNCK3F6 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factGIHDLIGL5SVC : ¬(TopologyByExample.OpenOrbitsSpace (spITKUNEY5CWYR)) :=
  propLogicEORSNBC7IGRK _ _ _ factIOBCSS7EZQXU («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factY2H7L6UG3PEH : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spITKUNEY5CWYR)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.factXYBZ3O7LXMQV factCGS7U3WEJAK3 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factHADEWE5SOZOE : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spITKUNEY5CWYR)) :=
  propLogicEORSNBC7IGRK _ _ _ factB72XALDKEVBX («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact345TZ2S7YFZE : ¬(TopologicalSpace.SeparableSpace (spITKUNEY5CWYR)) :=
  propLogicEORSNBC7IGRK _ _ _ factCXZM6464L3HT («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factLUIF5OOJLKSZ : TopologyByExample.CountableDenseHomogeneousSpace (spITKUNEY5CWYR) :=
  propLogicCMPIRBUYC3IY _ _ fact345TZ2S7YFZE (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spITKUNEY5CWYR)) (h1 := h1))
private theorem factUF4UTQKOQZEG : ¬(CompletelyRegularSpace (spITKUNEY5CWYR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factE3CGVL4TL3SH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spITKUNEY5CWYR)) :=
  propLogicHSOW4744KAQM _ _ factUF4UTQKOQZEG (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spITKUNEY5CWYR)))
private theorem factRQSZLY23R5DY : ¬(T2Space (spITKUNEY5CWYR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factPGPV3BPO24M7 : CompactSpace (spITKUNEY5CWYR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZYAIY5AKYIML fact6EQQNG2OQ3DL («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factTXFCJCM7CN7Y : ¬(TopologicalSpace.MetrizableSpace (spITKUNEY5CWYR)) :=
  propLogicEORSNBC7IGRK _ _ _ factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factOY3HAURU73KX : ¬(Finite (spITKUNEY5CWYR)) :=
  propLogicEORSNBC7IGRK _ _ _ factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factTZ6WLDNSMHGV : ¬(TopologyByExample.RigidSpace (spPWG5BMOB64FM)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factUKA7ZSVDYNBU («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factIBIE3R4DXWVM : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (ℕ)))
private theorem factUPP2JXHBDZJV : ¬(TopologyByExample.FiniteHomeomorphismGroup (spPWG5BMOB64FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factIBIE3R4DXWVM («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factO2CTDGI3E7JE : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factFITWG6JSBWWP («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (ℕ)))
private theorem factPVOYMMIVNM2I : ¬(TopologyByExample.CountableHomeomorphismGroup (spPWG5BMOB64FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factO2CTDGI3E7JE («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factYMEYH5TUYLPJ : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factH5K62LYUTHVU («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (ℕ)))
private theorem factSX27LSPUMLZU : ¬(TopologyByExample.AbelianHomeomorphismGroup (spPWG5BMOB64FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factYMEYH5TUYLPJ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factZL6URII75D7W : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (ℕ)))
private theorem factZXJGLVOA5KKD : ¬(TopologyByExample.TorsionHomeomorphismGroup (spPWG5BMOB64FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factZL6URII75D7W («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factCKAFGZPMHUHI : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ Shared01.fact6TTNLTE7KU5N Shared01.factLEYTNCXV3O3B (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem factXKBFBSFF2F53 : TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZZIFOKLGS7S3 Shared01.fact62R5D6IZTYWE (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h397 : Nonempty (OnePoint ℕ) := inferInstance
  exact h397
private theorem factMUX6DIXDC4JN : TopologyByExample.CompactOpenHomeoGroup (spPWG5BMOB64FM) :=
  have _h396 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h398 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factNHK25I5ZVUSG factCKAFGZPMHUHI Shared01.factYGHIXWDPNMXY factXKBFBSFF2F53 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factM4CGJ7FKX4UJ : ¬(TopologyByExample.HomogeneousSpace (spPWG5BMOB64FM)) :=
  have _h401 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h402 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG factCKAFGZPMHUHI («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factMTVMRSG7NMWO : T0Space (spPWG5BMOB64FM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.factI5XKYE2TLSHR («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factGPMKFUHYJ2SH : ¬(T1Space (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factALX6VAF45D2J : ¬(TopologyByExample.BihomogeneousSpace (spPWG5BMOB64FM)) :=
  propLogicNXLAYIACK4BU _ _ _ factMTVMRSG7NMWO factGPMKFUHYJ2SH (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spPWG5BMOB64FM)))
private theorem factZVVZ7ENGD2KS : ¬(TopologyByExample.SemiregularSpace (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact3OZDIWTIEH4R : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spPWG5BMOB64FM)) :=
  propLogicMOXRQAPASZVF _ _ _ factGPMKFUHYJ2SH factZVVZ7ENGD2KS (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spPWG5BMOB64FM)) (h2 := h2))
private theorem factIDXCZZX2CGWM : ¬(PreconnectedSpace (spPWG5BMOB64FM)) :=
  have _h416 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h417 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact4ADPZSNCNFBQ : ¬(DiscreteTopology (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIVJ4QCQ6ARWV («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factBAS4LONXH7YG : ¬(TopologyByExample.UniquelyHomogeneousSpace (spPWG5BMOB64FM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factIDXCZZX2CGWM fact4ADPZSNCNFBQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spPWG5BMOB64FM)) (h2 := h2))
private theorem factU5TEGDAWMVII : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factMBKX3KC6WEL3 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (ℕ)))
private theorem factNUTEM7BLS7ZO : TopologyByExample.FinitelyManyOrbitsSpace (spPWG5BMOB64FM) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factL2OVGAPPLGFR factU5TEGDAWMVII (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact7PQM2R3WOZCY : ¬(TopologyByExample.OpenOrbitsSpace (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact57GZFCJTI3QF : TopologyByExample.AlmostDiscreteSpace (OnePoint ℕ) :=
  propLogicIQ732YAP4WTM _ _ _ Shared01.factRSWT63ZE73VV Shared01.fact4Z7JRZS7IMMT («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem factIPGRUE5NI4GR : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact57GZFCJTI3QF (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint ℕ)))
private theorem fact2PQ4SA37NBNG : TopologyByExample.HomeomorphismFixedPointProperty (spPWG5BMOB64FM) :=
  have _h433 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h434 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factNHK25I5ZVUSG factCKAFGZPMHUHI factIPGRUE5NI4GR («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factNLL5KL7STA5H : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factO2W4VYGXXUK7 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem factQDVEFX7UOLSJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPWG5BMOB64FM)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ Shared01.factBZ6KLZQAS5QG factO2W4VYGXXUK7 Shared01.factCJF5HOYM4DMP Shared01.factIVJ4QCQ6ARWV («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factPXPZO7WDCZ2D : ¬(CompletelyRegularSpace (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact3Z4JRNFEGRVU : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPWG5BMOB64FM)) :=
  propLogicHSOW4744KAQM _ _ factPXPZO7WDCZ2D (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spPWG5BMOB64FM)))
private theorem factD7LVZHVXHJD3 : ¬(T2Space (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factUY4APVNY4QM3 : CompactSpace (spPWG5BMOB64FM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZYAIY5AKYIML Shared01.factZZIFOKLGS7S3 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factWJPBNHXGQ34C : ¬(TopologicalSpace.MetrizableSpace (spPWG5BMOB64FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factLQ5CN5DMWIVA : ¬(Finite (OnePoint ℕ)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem factLZ7VBREXGZYD : ¬(Finite (spPWG5BMOB64FM)) :=
  propLogicEORSNBC7IGRK _ _ _ factLQ5CN5DMWIVA («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem factK5PCWBASY3GD : ¬(TopologyByExample.RigidSpace (spQDLDCG7ZBWAV)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factRF3OPO5HU4JP : ¬(TopologyByExample.FiniteHomeomorphismGroup (spQDLDCG7ZBWAV)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factNAGRS5GASO6X : ¬(TopologyByExample.CountableHomeomorphismGroup (spQDLDCG7ZBWAV)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factVITDCH5LDRBZ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spQDLDCG7ZBWAV)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factUX7YFIZZATS7 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spQDLDCG7ZBWAV)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVOUPCFAS55WX : Nontrivial (CofiniteTopology ℕ) := by
  have h468 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h468
  have h467 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h468
    exact (inferInstance))
  exact h467
private theorem factOOZB5UEDHFY3 : TopologyByExample.CompactOpenHomeoGroup (spQDLDCG7ZBWAV) :=
  have _h469 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h470 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST factCKAFGZPMHUHI Shared01.factRVO4HR4FUZVT factXKBFBSFF2F53 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factFU7653SWJMQO : ¬(TopologyByExample.HomogeneousSpace (spQDLDCG7ZBWAV)) :=
  have _h473 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h474 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST factCKAFGZPMHUHI («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factZJ3I2RENOI5M : ¬(TopologyByExample.BihomogeneousSpace (spQDLDCG7ZBWAV)) :=
  propLogicHSOW4744KAQM _ _ factFU7653SWJMQO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQDLDCG7ZBWAV)))
private theorem factDPSLEV4JOFEG : ¬(T2Space (spQDLDCG7ZBWAV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h483 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h483
  have h482 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h483
    exact (inferInstance))
  exact h482
private theorem factOHWNLWRFULE2 : ¬(PreirreducibleSpace (spQDLDCG7ZBWAV)) :=
  have _h484 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h485 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact2GFIISMMFZHO : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spQDLDCG7ZBWAV)) :=
  propLogicMOXRQAPASZVF _ _ _ factDPSLEV4JOFEG factOHWNLWRFULE2 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spQDLDCG7ZBWAV)) (h2 := h2))
private theorem factKEF652QBMK4C : ¬(PreconnectedSpace (spQDLDCG7ZBWAV)) :=
  have _h490 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h491 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factDKFF6RELA3V3 : ¬(DiscreteTopology (spQDLDCG7ZBWAV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factVQNHEDQV3PDI : ¬(TopologyByExample.UniquelyHomogeneousSpace (spQDLDCG7ZBWAV)) :=
  propLogicLWJE4IVQAAPA _ _ _ factKEF652QBMK4C factDKFF6RELA3V3 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spQDLDCG7ZBWAV)) (h2 := h2))
private theorem factUJNLJ4WJ6U4J : TopologyByExample.FinitelyManyOrbitsSpace (spQDLDCG7ZBWAV) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT factU5TEGDAWMVII (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factVLFB735P3OTH : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ)) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.fact6TTNLTE7KU5N Shared01.factKE7NWQH5YH4U (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact7QIIYDTCHV5T : ¬(TopologyByExample.OpenOrbitsSpace (spQDLDCG7ZBWAV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factVLFB735P3OTH («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factAVG25VTTH4TG : TopologyByExample.HomeomorphismFixedPointProperty (spQDLDCG7ZBWAV) :=
  have _h503 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h504 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST factCKAFGZPMHUHI factIPGRUE5NI4GR («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact2AGBOWU2PDAS : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factVLFB735P3OTH (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (OnePoint ℕ)))
private theorem factMHJKV7AGVPZX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spQDLDCG7ZBWAV)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact2AGBOWU2PDAS («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact7FGJ5OUG57TG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQDLDCG7ZBWAV)) :=
  propLogicHI6W2S3HT4NO _ _ _ _ _ _ _ Shared01.fact4P6RP6FBJUFD factO2W4VYGXXUK7 Shared01.fact6TTNLTE7KU5N Shared01.factKE7NWQH5YH4U («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factCQ2GR5XTZ53N : ¬(CompletelyRegularSpace (spQDLDCG7ZBWAV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factKDBYOROBPZ4P : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQDLDCG7ZBWAV)) :=
  propLogicHSOW4744KAQM _ _ factCQ2GR5XTZ53N (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spQDLDCG7ZBWAV)))
private theorem fact2LRVJFMU6O7G : T1Space (spQDLDCG7ZBWAV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.factLEYTNCXV3O3B («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factKKKK3WDI3F4F : CompactSpace (spQDLDCG7ZBWAV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVBONXKV6KFI6 Shared01.factZZIFOKLGS7S3 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factK346WUNCRTEY : ¬(TopologicalSpace.MetrizableSpace (spQDLDCG7ZBWAV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factXEBZ7K6Y26LY : ¬(Finite (spQDLDCG7ZBWAV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem factMU3LICQKGCOJ : T0Space (spQDLDCG7ZBWAV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.factI5XKYE2TLSHR («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact3BW4LJFW2DLX : TopologyByExample.AlmostDiscreteSpace (spH7USJ5BJSMSL) :=
  have h530 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h530
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h530
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
private theorem factLYBRKTEKM2ZO : TopologyByExample.FinitelyManyOrbitsSpace (spH7USJ5BJSMSL) :=
  propLogic2ONNXVYZFURY _ _ fact3BW4LJFW2DLX (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (spH7USJ5BJSMSL)))
private theorem factK43SGDKTOKGZ : ¬(Countable (spH7USJ5BJSMSL)) :=
  have h534 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h534
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h534
    exact (TopologyByExample.Fortissimo.not_countable))
private theorem factME3ZTXGWTM6O : ¬(Finite (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ factK43SGDKTOKGZ (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (spH7USJ5BJSMSL)))
private theorem factXBNDTZNKYIHX : ¬(TopologyByExample.RigidSpace (spH7USJ5BJSMSL)) :=
  propLogicHXGCY2TARWSJ _ _ _ factLYBRKTEKM2ZO factME3ZTXGWTM6O (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (spH7USJ5BJSMSL)))
private theorem fact7XIHSDK6GWFV : ¬(TopologyByExample.RigidSpace (spBKKC4SR6BF7I)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factXBNDTZNKYIHX («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factEXGVGN6GHJFH : ¬(TopologyByExample.FiniteHomeomorphismGroup (spH7USJ5BJSMSL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLYBRKTEKM2ZO factME3ZTXGWTM6O (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (spH7USJ5BJSMSL)))
private theorem factOQ3BZV3OQEXO : ¬(TopologyByExample.FiniteHomeomorphismGroup (spBKKC4SR6BF7I)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factEXGVGN6GHJFH («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factE4V5FZWHSMDQ : ¬(TopologyByExample.CountableHomeomorphismGroup (spH7USJ5BJSMSL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLYBRKTEKM2ZO factK43SGDKTOKGZ (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (spH7USJ5BJSMSL)))
private theorem factAP5XMOQHM7PO : ¬(TopologyByExample.CountableHomeomorphismGroup (spBKKC4SR6BF7I)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factE4V5FZWHSMDQ («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factKTXYYNMT33NL : TopologyByExample.ScatteredSpace (spH7USJ5BJSMSL) :=
  propLogic2ONNXVYZFURY _ _ fact3BW4LJFW2DLX (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (spH7USJ5BJSMSL)))
private theorem factHCUENYLD2ZXE : ∃ o : LinearOrder (spH7USJ5BJSMSL), @OrderTopology (spH7USJ5BJSMSL) _ o.toPreorder := TopologyByExample.BlockOrders.fortissimo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMXIRPPEUZXHA : T2Space (spH7USJ5BJSMSL) := by
  first
  | infer_instance
  |
    have h552 : (∃ o : LinearOrder (spH7USJ5BJSMSL), @OrderTopology (spH7USJ5BJSMSL) _ o.toPreorder) → (T2Space (spH7USJ5BJSMSL)) := by
      clear * -
      let X : Type _ := spH7USJ5BJSMSL
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (spH7USJ5BJSMSL))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (spH7USJ5BJSMSL))
    have h551 : T2Space (spH7USJ5BJSMSL) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (spH7USJ5BJSMSL), @OrderTopology (spH7USJ5BJSMSL) _ o.toPreorder) (T2Space (spH7USJ5BJSMSL)) factHCUENYLD2ZXE h552
    exact h551
private theorem fact3FAYSWRUQJRR : T1Space (spH7USJ5BJSMSL) :=
  propLogicOVQ5B3QYRHE2 _ _ factMXIRPPEUZXHA (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (spH7USJ5BJSMSL)))
private theorem factXF6VMQZTXFKL : ¬(TopologyByExample.AbelianHomeomorphismGroup (spH7USJ5BJSMSL)) :=
  propLogicDYFBLI66A5FD _ _ _ _ factKTXYYNMT33NL fact3FAYSWRUQJRR factME3ZTXGWTM6O (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (spH7USJ5BJSMSL)))
private theorem factTAJSJMADAVZS : ¬(TopologyByExample.AbelianHomeomorphismGroup (spBKKC4SR6BF7I)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factXF6VMQZTXFKL («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factF45U34XAVQEO : ZeroDimensionalSpace (spH7USJ5BJSMSL) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
private theorem factR2IRZWZHLS4N : CompletelyRegularSpace (spH7USJ5BJSMSL) :=
  propLogicOVQ5B3QYRHE2 _ _ factF45U34XAVQEO (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (spH7USJ5BJSMSL)))
private theorem factQUXIBXKN22UO : RegularSpace (spH7USJ5BJSMSL) :=
  propLogic2ONNXVYZFURY _ _ factR2IRZWZHLS4N (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (spH7USJ5BJSMSL)))
private theorem factPT55GGEDZ2XW : ¬(TopologyByExample.TorsionHomeomorphismGroup (spH7USJ5BJSMSL)) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ factQUXIBXKN22UO factKTXYYNMT33NL factME3ZTXGWTM6O (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (spH7USJ5BJSMSL)))
private theorem factNNPYJ2YSCHI5 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spBKKC4SR6BF7I)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factPT55GGEDZ2XW («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factHNF66RAIWTPI : TotallyDisconnectedSpace (spH7USJ5BJSMSL) :=
  propLogicVXPYTCAQVOBL _ _ _ factKTXYYNMT33NL fact3FAYSWRUQJRR (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (spH7USJ5BJSMSL)))
private theorem factTPED5VANGRUB : TopologyByExample.AnticompactSpace (spH7USJ5BJSMSL) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.anticompactSpace))
private theorem factCWNNNLZOYWDF : TopologyByExample.CompactOpenHomeoGroup (spH7USJ5BJSMSL) :=
  propLogicILAKSUV5ZV37 _ _ _ factKTXYYNMT33NL factTPED5VANGRUB (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (spH7USJ5BJSMSL)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDY75TGXKHBIL : Nonempty (spH7USJ5BJSMSL) := by
  have h572 : Nonempty (spH7USJ5BJSMSL) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (inferInstance))
  exact h572
private theorem factE4N4IE57DYPG : TopologyByExample.CompactOpenHomeoGroup (spBKKC4SR6BF7I) :=
  have _h571 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h573 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factNHK25I5ZVUSG factHNF66RAIWTPI Shared01.factYGHIXWDPNMXY factCWNNNLZOYWDF («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factQ52I6E2FR7QE : ¬(TopologyByExample.HomogeneousSpace (spBKKC4SR6BF7I)) :=
  have _h576 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h577 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG factHNF66RAIWTPI («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factRORN34PLDK6R : T0Space (spH7USJ5BJSMSL) :=
  propLogic2ONNXVYZFURY _ _ factKTXYYNMT33NL (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (spH7USJ5BJSMSL)))
private theorem factA6D5DOHBXLMW : T0Space (spBKKC4SR6BF7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXHRH4IJ4M6QZ factRORN34PLDK6R («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factNYRMZEJ4ODJ3 : ¬(T1Space (spBKKC4SR6BF7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factZVRNIMQF5O4Z : ¬(TopologyByExample.BihomogeneousSpace (spBKKC4SR6BF7I)) :=
  propLogicNXLAYIACK4BU _ _ _ factA6D5DOHBXLMW factNYRMZEJ4ODJ3 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spBKKC4SR6BF7I)))
private theorem factZ5TGZF7OT7JN : ¬(TopologyByExample.SemiregularSpace (spBKKC4SR6BF7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factEJZO6DPKVW2I : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spBKKC4SR6BF7I)) :=
  propLogicMOXRQAPASZVF _ _ _ factNYRMZEJ4ODJ3 factZ5TGZF7OT7JN (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spBKKC4SR6BF7I)) (h2 := h2))
private theorem fact3745PJ223ENG : ¬(PreconnectedSpace (spBKKC4SR6BF7I)) :=
  have _h593 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h594 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem fact5XIUYCFONNOE : ¬(ExtremallyDisconnected (spH7USJ5BJSMSL)) :=
  have h599 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h599
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h599
    exact (TopologyByExample.Fortissimo.not_extremallyDisconnected))
private theorem factLH46XJGXJGWR : ¬(DiscreteTopology (spH7USJ5BJSMSL)) :=
  propLogicHSOW4744KAQM _ _ fact5XIUYCFONNOE (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (spH7USJ5BJSMSL)))
private theorem factVV2NSB44IIM5 : ¬(DiscreteTopology (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factLH46XJGXJGWR («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factTB4MF3SSVJKO : ¬(TopologyByExample.UniquelyHomogeneousSpace (spBKKC4SR6BF7I)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact3745PJ223ENG factVV2NSB44IIM5 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spBKKC4SR6BF7I)) (h2 := h2))
private theorem factXWG6NKJF2TVU : TopologyByExample.FinitelyManyOrbitsSpace (spBKKC4SR6BF7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factL2OVGAPPLGFR factLYBRKTEKM2ZO (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factFPR6QWK6MK7C : ¬(TopologyByExample.OpenOrbitsSpace (spH7USJ5BJSMSL)) :=
  propLogic5WFBFOOQH3TN _ _ fact3BW4LJFW2DLX (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (spH7USJ5BJSMSL)))
private theorem fact3L4BEXPTZHJK : ¬(TopologyByExample.OpenOrbitsSpace (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factFPR6QWK6MK7C («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factEFNOPSCNWHBY : TopologyByExample.HomeomorphismFixedPointProperty (spH7USJ5BJSMSL) :=
  propLogic2ONNXVYZFURY _ _ fact3BW4LJFW2DLX (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (spH7USJ5BJSMSL)))
private theorem factNWBSFC5MVOBG : TopologyByExample.HomeomorphismFixedPointProperty (spBKKC4SR6BF7I) :=
  have _h612 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h613 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factNHK25I5ZVUSG factHNF66RAIWTPI factEFNOPSCNWHBY («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factQILRTZ7KBHIV : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ factFPR6QWK6MK7C (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spH7USJ5BJSMSL)))
private theorem factZ2UQMBXBXODJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factQILRTZ7KBHIV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factOWKVY6624YBN : ¬(∀ S : Set (Set (spH7USJ5BJSMSL)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic35ABAMOZBBM3 _ _ _ fact3BW4LJFW2DLX factK43SGDKTOKGZ (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (spH7USJ5BJSMSL)) (h2 := h2))
private theorem fact6W2P3CUE3QLW : ¬(TopologicalSpace.SeparableSpace (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ factOWKVY6624YBN (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spH7USJ5BJSMSL)))
private theorem factMO3H4W75T64I : ¬(TopologicalSpace.SeparableSpace (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6W2P3CUE3QLW («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factZ5W3P2ET3TJE : TopologyByExample.CountableDenseHomogeneousSpace (spBKKC4SR6BF7I) :=
  propLogicCMPIRBUYC3IY _ _ factMO3H4W75T64I (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spBKKC4SR6BF7I)) (h1 := h1))
private theorem factBSDMZJMYDVIS : ¬(CompletelyRegularSpace (spBKKC4SR6BF7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem fact4UUB4FINAFLU : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spBKKC4SR6BF7I)) :=
  propLogicHSOW4744KAQM _ _ factBSDMZJMYDVIS (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spBKKC4SR6BF7I)))
private theorem fact2XAI7I3BYPFE : ¬(T2Space (spBKKC4SR6BF7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factK65HUV3NBLAG : ¬(SigmaCompactSpace (spH7USJ5BJSMSL)) :=
  propLogic35ABAMOZBBM3 _ _ _ factTPED5VANGRUB factK43SGDKTOKGZ (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (spH7USJ5BJSMSL)))
private theorem factBETUIDY7RZDG : ¬(CompactSpace (spH7USJ5BJSMSL)) :=
  propLogicHSOW4744KAQM _ _ factK65HUV3NBLAG (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (spH7USJ5BJSMSL)))
private theorem factJYS6JL5TMJDG : ¬(CompactSpace (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factBETUIDY7RZDG («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factRHBPKCPSKWDG : ¬(TopologyByExample.CountablePiCharacter (spH7USJ5BJSMSL)) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.fortissimo_one_piCharacter.ge))
private theorem factMWKB5HE4HYTA : ¬(FirstCountableTopology (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ factRHBPKCPSKWDG (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (spH7USJ5BJSMSL)))
private theorem factUY7AOQYYPCBX : ¬(TopologicalSpace.MetrizableSpace (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ factMWKB5HE4HYTA (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (spH7USJ5BJSMSL)))
private theorem factBTL5X5UZO5GB : ¬(TopologicalSpace.MetrizableSpace (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factUY7AOQYYPCBX («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem fact5GT7UGPYPZN4 : ¬(Finite (spBKKC4SR6BF7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factME3ZTXGWTM6O («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (spH7USJ5BJSMSL)))
private theorem factEERDZPZJBQAU : ¬(TopologyByExample.RigidSpace (spBNJUIBSIHCUR)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factIMMY4X4SO7C5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spBNJUIBSIHCUR)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factBNAKNKZWL5VV : ¬(TopologyByExample.CountableHomeomorphismGroup (spBNJUIBSIHCUR)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factL7J2WUBKVNHK : ¬(TopologyByExample.AbelianHomeomorphismGroup (spBNJUIBSIHCUR)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factDRLI6GYG65RS : ¬(TopologyByExample.TorsionHomeomorphismGroup (spBNJUIBSIHCUR)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factO4O45YSX6TI5 : TopologyByExample.CompactOpenHomeoGroup (spBNJUIBSIHCUR) :=
  have _h658 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h659 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST factHNF66RAIWTPI Shared01.factRVO4HR4FUZVT factCWNNNLZOYWDF («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factWRII5UFX4EQN : ¬(TopologyByExample.HomogeneousSpace (spBNJUIBSIHCUR)) :=
  have _h662 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h663 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST factHNF66RAIWTPI («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factNBVBRLQHMUQK : ¬(TopologyByExample.BihomogeneousSpace (spBNJUIBSIHCUR)) :=
  propLogicHSOW4744KAQM _ _ factWRII5UFX4EQN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spBNJUIBSIHCUR)))
private theorem factECEKC6Y6JJBS : ¬(T2Space (spBNJUIBSIHCUR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem fact7RMR2KQHVGO6 : ¬(PreirreducibleSpace (spBNJUIBSIHCUR)) :=
  have _h671 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h672 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem fact5I5CD3MXQXKH : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spBNJUIBSIHCUR)) :=
  propLogicMOXRQAPASZVF _ _ _ factECEKC6Y6JJBS fact7RMR2KQHVGO6 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spBNJUIBSIHCUR)) (h2 := h2))
private theorem factO6XMWHVAVGWH : ¬(PreconnectedSpace (spBNJUIBSIHCUR)) :=
  have _h677 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h678 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem fact6MQMWA7XO35N : ¬(DiscreteTopology (spBNJUIBSIHCUR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factNEDK2HLQWAAU : ¬(TopologyByExample.UniquelyHomogeneousSpace (spBNJUIBSIHCUR)) :=
  propLogicLWJE4IVQAAPA _ _ _ factO6XMWHVAVGWH fact6MQMWA7XO35N (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spBNJUIBSIHCUR)) (h2 := h2))
private theorem fact4U4RLXVUFDJD : TopologyByExample.FinitelyManyOrbitsSpace (spBNJUIBSIHCUR) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT factLYBRKTEKM2ZO (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem fact25N34UVZHWJG : ¬(TopologyByExample.OpenOrbitsSpace (spBNJUIBSIHCUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factFPR6QWK6MK7C («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factWGNWLADVGW4Z : TopologyByExample.HomeomorphismFixedPointProperty (spBNJUIBSIHCUR) :=
  have _h688 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h689 : Nonempty (spH7USJ5BJSMSL) := conditionDY75TGXKHBIL
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST factHNF66RAIWTPI factEFNOPSCNWHBY («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factURPX3BOLQLHS : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spBNJUIBSIHCUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQILRTZ7KBHIV («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factS4DT6BI4GKWV : ¬(TopologicalSpace.SeparableSpace (spBNJUIBSIHCUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact6W2P3CUE3QLW («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem fact3GF2QLCNAVNA : TopologyByExample.CountableDenseHomogeneousSpace (spBNJUIBSIHCUR) :=
  propLogicCMPIRBUYC3IY _ _ factS4DT6BI4GKWV (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spBNJUIBSIHCUR)) (h1 := h1))
private theorem factDV4KBAPKNARU : ¬(CompletelyRegularSpace (spBNJUIBSIHCUR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factX3TYG73IQBEI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spBNJUIBSIHCUR)) :=
  propLogicHSOW4744KAQM _ _ factDV4KBAPKNARU (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spBNJUIBSIHCUR)))
private theorem factTTEQNJPZVBOD : T1Space (spBNJUIBSIHCUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 fact3FAYSWRUQJRR («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factJUWFPXCFKEKU : ¬(CompactSpace (spBNJUIBSIHCUR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factBETUIDY7RZDG («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factLELGRKYX6FZD : ¬(TopologicalSpace.MetrizableSpace (spBNJUIBSIHCUR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factZJ3MISUOSDAM : ¬(Finite (spBNJUIBSIHCUR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factJP2VLYQ65KSB : T0Space (spBNJUIBSIHCUR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS factRORN34PLDK6R («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (spH7USJ5BJSMSL)))
private theorem factYSAR7LBR25PS : ¬(TopologyByExample.HomogeneousSpace (spH7USJ5BJSMSL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKTXYYNMT33NL factLH46XJGXJGWR (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spH7USJ5BJSMSL)))
private theorem fact6HFEKOD7BQGM : ¬(TopologyByExample.BihomogeneousSpace (spH7USJ5BJSMSL)) :=
  propLogicHSOW4744KAQM _ _ factYSAR7LBR25PS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spH7USJ5BJSMSL)))
private theorem factY424COSA7ETR : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ fact6HFEKOD7BQGM (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spH7USJ5BJSMSL)))
private theorem factATOXEMGV3SCQ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spH7USJ5BJSMSL)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factEFNOPSCNWHBY factME3ZTXGWTM6O (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := (spH7USJ5BJSMSL)))
private theorem fact3KPA55NKPINQ : TopologyByExample.RadialSpace (spH7USJ5BJSMSL) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.radial))
private theorem factDJOIA2GYUF4D : TopologyByExample.CountableSetsClosed (spH7USJ5BJSMSL) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.countableSetsClosed))
private theorem factO4HGRYVDVN5U : TopologyByExample.SequentiallyDiscreteSpace (spH7USJ5BJSMSL) :=
  propLogic2ONNXVYZFURY _ _ factDJOIA2GYUF4D (fun _ ↦ «conditional_rule.countable-sets-closed-implies-sequentially-discrete» (X := (spH7USJ5BJSMSL)))
private theorem factITR2JOLENQRX : TopologyByExample.CountableDenseHomogeneousSpace (spH7USJ5BJSMSL) :=
  propLogicNA4FZDH3CX7X _ _ _ fact3KPA55NKPINQ factO4HGRYVDVN5U (fun _ _ ↦ «conditional_rule.radial-sequentially-discrete-implies-countable-dense-homogeneous» (X := (spH7USJ5BJSMSL)))
private theorem fact2TP7JQIFCZGW : ¬(Subsingleton (spH7USJ5BJSMSL)) :=
  propLogicBTI3WTX5LYSO _ _ factLH46XJGXJGWR (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spH7USJ5BJSMSL)))
private theorem factAA7BB3YCPVWC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spH7USJ5BJSMSL)) :=
  propLogicPO62FX7M2V75 _ _ _ factEFNOPSCNWHBY fact2TP7JQIFCZGW (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (spH7USJ5BJSMSL)))
private theorem factOQSSLWT7MO5S : ¬(LocallyConnectedSpace (spH7USJ5BJSMSL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factF45U34XAVQEO fact5XIUYCFONNOE (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-extremally-disconnected» (X := (spH7USJ5BJSMSL)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSKEU67UWDSVN : ¬(PreconnectedSpace (spH7USJ5BJSMSL)) := by
  have h732 : (∃ o : LinearOrder (spH7USJ5BJSMSL), @OrderTopology (spH7USJ5BJSMSL) _ o.toPreorder) → (PreconnectedSpace (spH7USJ5BJSMSL)) → (LocallyConnectedSpace (spH7USJ5BJSMSL)) := by
    clear * -
    let X : Type _ := spH7USJ5BJSMSL
    intro h1 h2
    let : PreconnectedSpace (spH7USJ5BJSMSL) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (spH7USJ5BJSMSL))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (spH7USJ5BJSMSL))
  have h729 : ¬(PreconnectedSpace (spH7USJ5BJSMSL)) := propLogicNXLAYIACK4BU (PreconnectedSpace (spH7USJ5BJSMSL)) (∃ o : LinearOrder (spH7USJ5BJSMSL), @OrderTopology (spH7USJ5BJSMSL) _ o.toPreorder) (LocallyConnectedSpace (spH7USJ5BJSMSL)) factHCUENYLD2ZXE factOQSSLWT7MO5S h732
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSBKSTTJV2H7D : ¬(TopologyByExample.RigidSpace (spX23743DY53YG)) := by
  have h734 : ((TopologyByExample.RigidSpace (spX23743DY53YG)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spX23743DY53YG)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h733 : ¬(TopologyByExample.RigidSpace (spX23743DY53YG)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spX23743DY53YG)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact2ESYDIVR5OIA h734
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factA6OUWJ6L4MBM : ¬(TopologyByExample.FiniteHomeomorphismGroup (spX23743DY53YG)) := by
  have h736 : ((TopologyByExample.FiniteHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h735 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spX23743DY53YG)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spX23743DY53YG)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factNR2V3EE7O2ON h736
  exact h735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUBDTUUFRCEUR : TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG) := by
  have h738 : ((TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h737 : TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factK6FTKESJBT67 h738
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQZZ2VL6WPFW5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spX23743DY53YG)) := by
  have h740 : ((TopologyByExample.AbelianHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h739 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spX23743DY53YG)) := propLogic65OWCPMFE6TS (TopologyByExample.AbelianHomeomorphismGroup (spX23743DY53YG)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact54MAI3LKEJGR h740
  exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65JCTUBXSRIM : ¬(TopologyByExample.TorsionHomeomorphismGroup (spX23743DY53YG)) := by
  have h742 : ((TopologyByExample.TorsionHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spX23743DY53YG)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h741 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spX23743DY53YG)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spX23743DY53YG)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact4STSRSDFCY5H h742
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDOF4EKIXBDX7 : ¬(TopologyByExample.CompactOpenHomeoGroup (spX23743DY53YG)) := by
  have h744 : ((TopologyByExample.CompactOpenHomeoGroup (spX23743DY53YG)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spX23743DY53YG)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h743 : ¬(TopologyByExample.CompactOpenHomeoGroup (spX23743DY53YG)) := propLogic65OWCPMFE6TS (TopologyByExample.CompactOpenHomeoGroup (spX23743DY53YG)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factKJPFKHJNOJMN h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOBICG4ODYEJK : TopologyByExample.HasIsolatedPoint (spX23743DY53YG) := by
  have h747 : (((TopologyByExample.HasIsolatedPoint (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (spX23743DY53YG))))
  have h746 : TopologyByExample.HasIsolatedPoint (spX23743DY53YG) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HasIsolatedPoint (spX23743DY53YG)) h747
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKPVTHHYBTZQW : ¬(TopologyByExample.ScatteredSpace (spX23743DY53YG)) := by
  have h750 : ((TopologyByExample.ScatteredSpace (spX23743DY53YG)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spX23743DY53YG)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h749 : ¬(TopologyByExample.ScatteredSpace (spX23743DY53YG)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spX23743DY53YG)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factPLFX27NQDOY7 h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57KP67SZQCEW : ¬(DiscreteTopology (spX23743DY53YG)) := by
  have h751 : (DiscreteTopology (spX23743DY53YG)) → (TopologyByExample.ScatteredSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1
    let : DiscreteTopology (spX23743DY53YG) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spX23743DY53YG))
  have h748 : ¬(DiscreteTopology (spX23743DY53YG)) := propLogicHSOW4744KAQM (DiscreteTopology (spX23743DY53YG)) (TopologyByExample.ScatteredSpace (spX23743DY53YG)) factKPVTHHYBTZQW h751
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAU6RQR2R5PFQ : ¬(TopologyByExample.HomogeneousSpace (spX23743DY53YG)) := by
  have h752 : (TopologyByExample.HomogeneousSpace (spX23743DY53YG)) → (TopologyByExample.HasIsolatedPoint (spX23743DY53YG)) → (DiscreteTopology (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spX23743DY53YG) := h1
    let : TopologyByExample.HasIsolatedPoint (spX23743DY53YG) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (spX23743DY53YG))
  have h745 : ¬(TopologyByExample.HomogeneousSpace (spX23743DY53YG)) := propLogic4Y7JZ2XRXGXJ (DiscreteTopology (spX23743DY53YG)) (TopologyByExample.HasIsolatedPoint (spX23743DY53YG)) (TopologyByExample.HomogeneousSpace (spX23743DY53YG)) factOBICG4ODYEJK fact57KP67SZQCEW h752
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6J7BALSMRTOJ : T0Space (spX23743DY53YG) := by
  have h755 : ((T0Space (spX23743DY53YG)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (spX23743DY53YG)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h754 : T0Space (spX23743DY53YG) := propLogicKYWSBY647C7G (T0Space (spX23743DY53YG)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factMNYLECT6UHUE h755
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24KPZPD4VMJP : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h759 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h758 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogicOVQ5B3QYRHE2 (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact3IJKEGW572D6 h759
  exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXFNYICSEOX3P : ∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h760 : (((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-limit-point-compact» (X := X) : ((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s))))
  have h757 : ∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogicQM2ZADIZB74N (∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact24KPZPD4VMJP h760
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJN5R3SJAAV4R : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h764 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h763 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ h764
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5GBQQPPCTZ3L : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h765 : (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h762 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7P4VMALEVM6E (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factJN5R3SJAAV4R Shared01.factNEHN2ICPOTXH h765
  exact h762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3REVV7KML6MT : ¬(CountablyCompactSpace (spX23743DY53YG)) := by
  have h766 : ((CountablyCompactSpace (spX23743DY53YG)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countably-compact» (X := X) : (CountablyCompactSpace (spX23743DY53YG)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h761 : ¬(CountablyCompactSpace (spX23743DY53YG)) := propLogic65OWCPMFE6TS (CountablyCompactSpace (spX23743DY53YG)) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact5GBQQPPCTZ3L h766
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP4I2SY6US2DM : ¬(T1Space (spX23743DY53YG)) := by
  have h767 : (T1Space (spX23743DY53YG)) → (∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : T1Space (spX23743DY53YG) := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace (spX23743DY53YG))
  have h756 : ¬(T1Space (spX23743DY53YG)) := propLogic4Y7JZ2XRXGXJ (CountablyCompactSpace (spX23743DY53YG)) (∀ s : Set (spX23743DY53YG), s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space (spX23743DY53YG)) factXFNYICSEOX3P fact3REVV7KML6MT h767
  exact h756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSKUXA5J3F3SH : ¬(TopologyByExample.BihomogeneousSpace (spX23743DY53YG)) := by
  have h768 : (T0Space (spX23743DY53YG)) → (TopologyByExample.BihomogeneousSpace (spX23743DY53YG)) → (T1Space (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : T0Space (spX23743DY53YG) := h1
    let : TopologyByExample.BihomogeneousSpace (spX23743DY53YG) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (spX23743DY53YG))
  have h753 : ¬(TopologyByExample.BihomogeneousSpace (spX23743DY53YG)) := propLogicNXLAYIACK4BU (TopologyByExample.BihomogeneousSpace (spX23743DY53YG)) (T0Space (spX23743DY53YG)) (T1Space (spX23743DY53YG)) fact6J7BALSMRTOJ factP4I2SY6US2DM h768
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU5W7EZZAZRVS : ¬(CompactSpace (spX23743DY53YG)) := by
  have h772 : ((CompactSpace (spX23743DY53YG)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (spX23743DY53YG)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h771 : ¬(CompactSpace (spX23743DY53YG)) := propLogic65OWCPMFE6TS (CompactSpace (spX23743DY53YG)) (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factNEHN2ICPOTXH h772
  exact h771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factERC5JINUJ3WF : ¬(IndiscreteTopology (spX23743DY53YG)) := by
  have h773 : (IndiscreteTopology (spX23743DY53YG)) → (CompactSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1
    let : IndiscreteTopology (spX23743DY53YG) := h1
    exact («conditional_rule.indiscrete-implies-compact» (X := X) : CompactSpace (spX23743DY53YG))
  have h770 : ¬(IndiscreteTopology (spX23743DY53YG)) := propLogicBTI3WTX5LYSO (CompactSpace (spX23743DY53YG)) (IndiscreteTopology (spX23743DY53YG)) factU5W7EZZAZRVS h773
  exact h770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOZSVLFVKBMI7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spX23743DY53YG)) := by
  have h774 : (TopologyByExample.StronglyTwoHomogeneousSpace (spX23743DY53YG)) → (¬(T1Space (spX23743DY53YG))) → (IndiscreteTopology (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spX23743DY53YG) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-indiscrete» (X := X) (h2 := h2) : IndiscreteTopology (spX23743DY53YG))
  have h769 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spX23743DY53YG)) := propLogicMOXRQAPASZVF (IndiscreteTopology (spX23743DY53YG)) (TopologyByExample.StronglyTwoHomogeneousSpace (spX23743DY53YG)) (T1Space (spX23743DY53YG)) factP4I2SY6US2DM factERC5JINUJ3WF h774
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIEQEQKXRFQUL : TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG) := by
  have h777 : (((TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG))))
  have h776 : TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG)) h777
  exact h776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX62GA5BSZUY6 : ¬(Finite (spX23743DY53YG)) := by
  have h779 : ((Finite (spX23743DY53YG)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (spX23743DY53YG)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h778 : ¬(Finite (spX23743DY53YG)) := propLogic65OWCPMFE6TS (Finite (spX23743DY53YG)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factDKQTO2OOPHGS h779
  exact h778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOKXRCDKVHYSB : ¬(TopologyByExample.UniquelyHomogeneousSpace (spX23743DY53YG)) := by
  have h780 : (TopologyByExample.UniquelyHomogeneousSpace (spX23743DY53YG)) → (TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG)) → (Finite (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spX23743DY53YG) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spX23743DY53YG))
  have h775 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spX23743DY53YG)) := propLogic4Y7JZ2XRXGXJ (Finite (spX23743DY53YG)) (TopologyByExample.HomeomorphismFixedPointProperty (spX23743DY53YG)) (TopologyByExample.UniquelyHomogeneousSpace (spX23743DY53YG)) factIEQEQKXRFQUL factX62GA5BSZUY6 h780
  exact h775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPQ26F347NWPH : TopologyByExample.FinitelyManyOrbitsSpace (spX23743DY53YG) := by
  have h782 : ((TopologyByExample.FinitelyManyOrbitsSpace (spX23743DY53YG)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spX23743DY53YG)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h781 : TopologyByExample.FinitelyManyOrbitsSpace (spX23743DY53YG) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spX23743DY53YG)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factXNK2ZA4GSW3G h782
  exact h781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC2GW3OUSTH43 : Countable (spX23743DY53YG) := by
  have h785 : ((Countable (spX23743DY53YG)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (spX23743DY53YG)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h784 : Countable (spX23743DY53YG) := propLogicKYWSBY647C7G (Countable (spX23743DY53YG)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ h785
  exact h784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2EL4YUYJG5GZ : BaireSpace (spX23743DY53YG) := by
  have h787 : (((BaireSpace (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (spX23743DY53YG))))
  have h786 : BaireSpace (spX23743DY53YG) := propLogicQ2XXCAEDUIB6 (BaireSpace (spX23743DY53YG)) h787
  exact h786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBH76DPYMBXRJ : AlexandrovDiscrete (spX23743DY53YG) := by
  have h790 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.closed-extension-alexandrov» (X := X) : AlexandrovDiscrete (spX23743DY53YG))
  have h789 : AlexandrovDiscrete (spX23743DY53YG) := propLogicOVQ5B3QYRHE2 (AlexandrovDiscrete (spX23743DY53YG)) (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factSYIKKAXJGJJL h790
  exact h789
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYG6T32RZC4OE : ¬(R0Space (spX23743DY53YG)) := by
  have h791 : (TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG)) → (AlexandrovDiscrete (spX23743DY53YG)) → (R0Space (spX23743DY53YG)) → (Finite (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG) := h1
    let : AlexandrovDiscrete (spX23743DY53YG) := h2
    let : R0Space (spX23743DY53YG) := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite (spX23743DY53YG))
  have h788 : ¬(R0Space (spX23743DY53YG)) := propLogicMRIYWJYDYRXC (AlexandrovDiscrete (spX23743DY53YG)) (TopologyByExample.CountableHomeomorphismGroup (spX23743DY53YG)) (Finite (spX23743DY53YG)) (R0Space (spX23743DY53YG)) factUBDTUUFRCEUR factBH76DPYMBXRJ factX62GA5BSZUY6 h791
  exact h788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLHR22ALA64RA : ¬(TopologyByExample.OpenOrbitsSpace (spX23743DY53YG)) := by
  have h792 : (Countable (spX23743DY53YG)) → (BaireSpace (spX23743DY53YG)) → (TopologyByExample.OpenOrbitsSpace (spX23743DY53YG)) → (R0Space (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2 h3
    let : Countable (spX23743DY53YG) := h1
    let : BaireSpace (spX23743DY53YG) := h2
    let : TopologyByExample.OpenOrbitsSpace (spX23743DY53YG) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space (spX23743DY53YG))
  have h783 : ¬(TopologyByExample.OpenOrbitsSpace (spX23743DY53YG)) := propLogicEE4JCWCB7VBZ (BaireSpace (spX23743DY53YG)) (Countable (spX23743DY53YG)) (TopologyByExample.OpenOrbitsSpace (spX23743DY53YG)) (R0Space (spX23743DY53YG)) factC2GW3OUSTH43 fact2EL4YUYJG5GZ factYG6T32RZC4OE h792
  exact h783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIROGGCKVB5MJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spX23743DY53YG)) := by
  have h794 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spX23743DY53YG)) → (TopologyByExample.OpenOrbitsSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spX23743DY53YG) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spX23743DY53YG))
  have h793 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spX23743DY53YG)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (spX23743DY53YG)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spX23743DY53YG)) factLHR22ALA64RA h794
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCJA3QXESUGN2 : TopologicalSpace.SeparableSpace (spX23743DY53YG) := by
  have h797 : (((TopologicalSpace.SeparableSpace (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (spX23743DY53YG))))
  have h796 : TopologicalSpace.SeparableSpace (spX23743DY53YG) := propLogicQ2XXCAEDUIB6 (TopologicalSpace.SeparableSpace (spX23743DY53YG)) h797
  exact h796
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZPHZ3WAHMGS3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spX23743DY53YG)) := by
  have h798 : (TopologicalSpace.SeparableSpace (spX23743DY53YG)) → (TopologyByExample.CountableDenseHomogeneousSpace (spX23743DY53YG)) → (T1Space (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (spX23743DY53YG) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (spX23743DY53YG) := h2
    exact («conditional_rule.separable-cdh-implies-t1» (X := X) : T1Space (spX23743DY53YG))
  have h795 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spX23743DY53YG)) := propLogicNXLAYIACK4BU (TopologyByExample.CountableDenseHomogeneousSpace (spX23743DY53YG)) (TopologicalSpace.SeparableSpace (spX23743DY53YG)) (T1Space (spX23743DY53YG)) factCJA3QXESUGN2 factP4I2SY6US2DM h798
  exact h795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6VH3VID2UPK2 : LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h803 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h802 : LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factSYIKKAXJGJJL h803
  exact h802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEHQVYSFOOZFF : WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h804 : (LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.locally-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h801 : WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (LocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact6VH3VID2UPK2 h804
  exact h801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factS6SOC4MDNPZ3 : WeaklyLocallyCompactSpace (spX23743DY53YG) := by
  have h805 : ((WeaklyLocallyCompactSpace (spX23743DY53YG)) ↔ (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-weakly-locally-compact» (X := X) : (WeaklyLocallyCompactSpace (spX23743DY53YG)) ↔ (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h800 : WeaklyLocallyCompactSpace (spX23743DY53YG) := propLogicKYWSBY647C7G (WeaklyLocallyCompactSpace (spX23743DY53YG)) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factEHQVYSFOOZFF h805
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2Y3NFGDWSLJW : ¬(ParacompactSpace (spX23743DY53YG)) := by
  have h807 : (((ParacompactSpace (spX23743DY53YG)) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ParacompactSpace (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-paracompact» (X := X) : ((ParacompactSpace (spX23743DY53YG)) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ParacompactSpace (spX23743DY53YG))))
  have h806 : ¬(ParacompactSpace (spX23743DY53YG)) := propLogic5ZRIUPBRTMDM (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ParacompactSpace (spX23743DY53YG)) Shared01.factNEHN2ICPOTXH h807
  exact h806
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFNIJWIS2Z6AF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spX23743DY53YG)) := by
  have h808 : (TopologyByExample.AdmitsTopologicalGroupStructure (spX23743DY53YG)) → (WeaklyLocallyCompactSpace (spX23743DY53YG)) → (ParacompactSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spX23743DY53YG) := h1
    let : WeaklyLocallyCompactSpace (spX23743DY53YG) := h2
    exact («conditional_rule.admits-group-structure-weakly-locally-compact-implies-paracompact» (X := X) : ParacompactSpace (spX23743DY53YG))
  have h799 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spX23743DY53YG)) := propLogicT6Q6UI2ZKA6R (TopologyByExample.AdmitsTopologicalGroupStructure (spX23743DY53YG)) (ParacompactSpace (spX23743DY53YG)) (WeaklyLocallyCompactSpace (spX23743DY53YG)) factS6SOC4MDNPZ3 fact2Y3NFGDWSLJW h808
  exact h799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJSBALZL52SRE : SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h812 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h811 : SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ h812
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOOBQFE2V5QJS : SigmaCompactSpace (spX23743DY53YG) := by
  have h813 : ((SigmaCompactSpace (spX23743DY53YG)) ↔ (SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-sigma-compact» (X := X) : (SigmaCompactSpace (spX23743DY53YG)) ↔ (SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h810 : SigmaCompactSpace (spX23743DY53YG) := propLogicKYWSBY647C7G (SigmaCompactSpace (spX23743DY53YG)) (SigmaCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factJSBALZL52SRE h813
  exact h810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC4BPMJ3U66CA : ¬(TopologyByExample.MetacompactSpace (spX23743DY53YG)) := by
  have h815 : (((TopologyByExample.MetacompactSpace (spX23743DY53YG)) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.MetacompactSpace (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-metacompact» (X := X) : ((TopologyByExample.MetacompactSpace (spX23743DY53YG)) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.MetacompactSpace (spX23743DY53YG))))
  have h814 : ¬(TopologyByExample.MetacompactSpace (spX23743DY53YG)) := propLogic5ZRIUPBRTMDM (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.MetacompactSpace (spX23743DY53YG)) Shared01.factNEHN2ICPOTXH h815
  exact h814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEBCY6WUALXEF : ¬(T2Space (spX23743DY53YG)) := by
  have h816 : (SigmaCompactSpace (spX23743DY53YG)) → (T2Space (spX23743DY53YG)) → (TopologyByExample.MetacompactSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1 h2
    let : SigmaCompactSpace (spX23743DY53YG) := h1
    let : T2Space (spX23743DY53YG) := h2
    exact («conditional_rule.sigma-compact-t2-implies-metacompact» (X := X) : TopologyByExample.MetacompactSpace (spX23743DY53YG))
  have h809 : ¬(T2Space (spX23743DY53YG)) := propLogicHXGCY2TARWSJ (TopologyByExample.MetacompactSpace (spX23743DY53YG)) (SigmaCompactSpace (spX23743DY53YG)) (T2Space (spX23743DY53YG)) factOOBQFE2V5QJS factC4BPMJ3U66CA h816
  exact h809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5DW62XTFK5SK : TopologyByExample.PathPreconnectedSpace (spX23743DY53YG) := by
  have h819 : (((TopologyByExample.PathPreconnectedSpace (spX23743DY53YG)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (spX23743DY53YG))))
  have h818 : TopologyByExample.PathPreconnectedSpace (spX23743DY53YG) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (spX23743DY53YG)) h819
  exact h818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGAV46SJMQWX2 : PreconnectedSpace (spX23743DY53YG) := by
  have h820 : (TopologyByExample.PathPreconnectedSpace (spX23743DY53YG)) → (PreconnectedSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (spX23743DY53YG) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (spX23743DY53YG))
  have h817 : PreconnectedSpace (spX23743DY53YG) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spX23743DY53YG)) (TopologyByExample.PathPreconnectedSpace (spX23743DY53YG)) fact5DW62XTFK5SK h820
  exact h817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3SCAKWJ26T4G : ¬(TopologicalSpace.MetrizableSpace (spX23743DY53YG)) := by
  have h822 : (TopologicalSpace.MetrizableSpace (spX23743DY53YG)) → (ParacompactSpace (spX23743DY53YG)) := by
    clear * -
    let X : Type _ := spX23743DY53YG
    intro h1
    let : TopologicalSpace.MetrizableSpace (spX23743DY53YG) := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace (spX23743DY53YG))
  have h821 : ¬(TopologicalSpace.MetrizableSpace (spX23743DY53YG)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spX23743DY53YG)) (ParacompactSpace (spX23743DY53YG)) fact2Y3NFGDWSLJW h822
  exact h821
private theorem factRUWHGC5W4KW2 : TopologyByExample.RigidSpace TopologyByExample.RigidCubeQuotient.Continuum := TopologyByExample.RigidCubeQuotient.Continuum.rigid
private theorem factMMDGO6G3FWG7 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factRUWHGC5W4KW2 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factGUUJ3CQBMTMK : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factMMDGO6G3FWG7 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factVXUEYKXJZAWE : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factRUWHGC5W4KW2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem fact2XXZ6HBGO4E2 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogic2ONNXVYZFURY _ _ factMMDGO6G3FWG7 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factP6TZ2MSWQDAM : CompactSpace TopologyByExample.RigidCubeQuotient.Continuum := inferInstance
private theorem factP4VNSDND7XLK : T2Space TopologyByExample.RigidCubeQuotient.Continuum := inferInstance
private theorem factLW27U25EWN7V : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicB6XQEAJICZUX _ _ _ factP6TZ2MSWQDAM factP4VNSDND7XLK (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factO63RCJAIWD6H : ¬(SecondCountableTopology TopologyByExample.RigidCubeQuotient.Continuum) := TopologyByExample.RigidCubeQuotient.Continuum.not_secondCountableTopology
private theorem factCBF2U2GPU7F2 : ¬(Finite TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicHSOW4744KAQM _ _ factO63RCJAIWD6H (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem fact535JAVXV6INR : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factMMDGO6G3FWG7 factCBF2U2GPU7F2 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factCRIMZBH47PSR : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicHSOW4744KAQM _ _ fact535JAVXV6INR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factKV6655XNVV3L : T0Space TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogic2ONNXVYZFURY _ _ factRUWHGC5W4KW2 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem fact32Q5UWOVKJTU : TopologyByExample.ContainsBetaNat TopologyByExample.RigidCubeQuotient.Continuum := TopologyByExample.RigidCubeQuotient.Continuum.containsBetaNat
private theorem factGOCBLTEPEPAE : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogic5WFBFOOQH3TN _ _ fact32Q5UWOVKJTU (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factXWHHBENA2WQG : ¬(DiscreteTopology TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicHSOW4744KAQM _ _ factGOCBLTEPEPAE (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factJWIKZVS5G7OC : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factVXUEYKXJZAWE factKV6655XNVV3L factXWHHBENA2WQG (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factHT7Y6I6CKTFI : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicBTI3WTX5LYSO _ _ fact535JAVXV6INR (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factK2QCKC2W5HTC : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicHXGCY2TARWSJ _ _ _ factMMDGO6G3FWG7 factCBF2U2GPU7F2 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem fact6AQERSDOT4US : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicCEAWPNL42FWE _ _ _ factP6TZ2MSWQDAM factK2QCKC2W5HTC (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem fact7JZBG2K2A4UB : ¬(Subsingleton TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicBTI3WTX5LYSO _ _ factCBF2U2GPU7F2 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem fact2QIJDJKDXQ57 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicZAO4KPUPURWI _ _ _ factRUWHGC5W4KW2 fact7JZBG2K2A4UB (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidCubeQuotient.Continuum)) (h2 := h2))
private theorem factYXK3HNAJW2MB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factVXUEYKXJZAWE factKV6655XNVV3L factXWHHBENA2WQG (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factP6JXUI53OHOE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RigidCubeQuotient.Continuum) := TopologyByExample.RigidCubeQuotient.Continuum.not_separableSpace
private theorem factE3OKCIBVHVKP : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicCMPIRBUYC3IY _ _ factP6JXUI53OHOE (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RigidCubeQuotient.Continuum)) (h1 := h1))
private theorem factAG577UUAZCL7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicHSOW4744KAQM _ _ factCRIMZBH47PSR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factVSNFI2NOO72N : T1Space TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factP4VNSDND7XLK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factZRZ4UIBZSHYY : TopologyByExample.ArcConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum := TopologyByExample.RigidCubeQuotient.Continuum.arcConnectedSpace
private theorem factFXI46TH6IYBV : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogic2ONNXVYZFURY _ _ factZRZ4UIBZSHYY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factUJZPBMW2A2MM : PreconnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factFXI46TH6IYBV (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factIZQG2ZBTSKUU : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogic5WFBFOOQH3TN _ _ fact32Q5UWOVKJTU (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
private theorem factMTCPLFCPD37Q : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
  propLogicBTI3WTX5LYSO _ _ factIZQG2ZBTSKUU (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.RigidCubeQuotient.Continuum)))
-- 00000100001010001100100: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (T1Space (ℕ ⊕ unitInterval)) ∧ (T2Space (ℕ ⊕ unitInterval)) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval)) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(Finite (ℕ ⊕ unitInterval))) := ⟨factUVJGLPYNO6TF, factJBBFX4IXERTA, factDYNTXUOXV7LY, factFFT7ITQKZNCJ, factK67UXOVRU4V6, factOGCVV3ZLF7BM, factR7CJN4JG7M3B, factKOVG3CLMMEZW, factYYE47674D5BT, factBPEGR4QFPLFH, factU3225TTW4OYS, factNVN5H6V5U7IA, factTKMH24SLBCCC, factQRE2YQNN45DX, factYRXFCWRMGXLJ, factBXNIXEHWKHO7, fact7GKH5ER5KIOP, factEDPLNWZHZWZS, fact26ZB4I7DBMXB, factLMKQKRTVCIJ3, factAPHSBMG2XSTB, fact7LOM2OBW47EW, factSQBLKJ2QWN3F⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  Core.mk_realises 1250336 (dec_false factUVJGLPYNO6TF) (dec_false factJBBFX4IXERTA) (dec_false factDYNTXUOXV7LY) (dec_false factFFT7ITQKZNCJ) (dec_false factK67UXOVRU4V6) (dec_true factOGCVV3ZLF7BM) (dec_false factR7CJN4JG7M3B) (dec_false factKOVG3CLMMEZW) (dec_false factYYE47674D5BT) (dec_false factBPEGR4QFPLFH) (dec_true factU3225TTW4OYS) (dec_false factNVN5H6V5U7IA) (dec_true factTKMH24SLBCCC) (dec_false factQRE2YQNN45DX) (dec_false factYRXFCWRMGXLJ) (dec_false factBXNIXEHWKHO7) (dec_true fact7GKH5ER5KIOP) (dec_true factEDPLNWZHZWZS) (dec_false fact26ZB4I7DBMXB) (dec_false factLMKQKRTVCIJ3) (dec_true factAPHSBMG2XSTB) (dec_false fact7LOM2OBW47EW) (dec_false factSQBLKJ2QWN3F)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, factFZ6MA62G7M67, realises13⟩
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨factPJAPVVLJKCYU, factZMIISO3PECEO, factIERCKZ74DKV7, factVQIZTXGMIXXI, factGZZN2X4TVGQJ, factMU2QGWOP6WZ5, factNCH7QW54QYYD, factMH44JXQ53TZL, factY3ESRBTWBSZI, fact6FKE4YJGX2GW, factU4BELJNXJC4Q, factWNTK3ZCHYEKP, factVIG63DW45KNA, factIZ2LRNAVHVFA, fact7CVWAPRTEP6A, factL6VBDXZG6FOW, factUZYEZXCYKM3M, factVIONF3WSHEOA, factXVWNCI27WN3U, factF3SNHHYOP7Q4, factQDWJXACU4W7M, fact3O2BDCWPRG43, factPN63RFF5VRT2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false factPJAPVVLJKCYU) (dec_false factZMIISO3PECEO) (dec_true factIERCKZ74DKV7) (dec_true factVQIZTXGMIXXI) (dec_false factGZZN2X4TVGQJ) (dec_false factMU2QGWOP6WZ5) (dec_false factNCH7QW54QYYD) (dec_false factMH44JXQ53TZL) (dec_false factY3ESRBTWBSZI) (dec_false fact6FKE4YJGX2GW) (dec_true factU4BELJNXJC4Q) (dec_false factWNTK3ZCHYEKP) (dec_true factVIG63DW45KNA) (dec_false factIZ2LRNAVHVFA) (dec_false fact7CVWAPRTEP6A) (dec_false factL6VBDXZG6FOW) (dec_false factUZYEZXCYKM3M) (dec_false factVIONF3WSHEOA) (dec_false factXVWNCI27WN3U) (dec_true factF3SNHHYOP7Q4) (dec_false factQDWJXACU4W7M) (dec_false fact3O2BDCWPRG43) (dec_false factPN63RFF5VRT2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, factHL6SBQNPQ4F3, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨factGO5TDBFEQ4GI, factRUJ3ZBP7SO5Z, factPMOTDSZJ6PSS, factO4H6B6FYTDHT, factABEIIKPXB5OQ, factH7STCXXDQTH5, factG63DCWAHW3YE, fact3VLLPAM4B275, factPI5UZOJZZMEO, factJYFUHZJQBPU5, factF5LIWE33XNEY, factDFL3CQUQOFSN, factLAKCEW5FYKEA, factQFWGEUPRSWWL, fact6VWZQMU4B3KE, fact34I2C4QJ52PM, fact2SL22MZLW3GK, factWASOPCNY4S73, factV57ZJMZMMMFA, factPR3JJMHK6PJA, factBUWN5UODIR26, factQR3NL7IWTDTO, factWDPP6TLBMAQA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false factGO5TDBFEQ4GI) (dec_false factRUJ3ZBP7SO5Z) (dec_true factPMOTDSZJ6PSS) (dec_true factO4H6B6FYTDHT) (dec_false factABEIIKPXB5OQ) (dec_false factH7STCXXDQTH5) (dec_false factG63DCWAHW3YE) (dec_false fact3VLLPAM4B275) (dec_false factPI5UZOJZZMEO) (dec_false factJYFUHZJQBPU5) (dec_true factF5LIWE33XNEY) (dec_false factDFL3CQUQOFSN) (dec_true factLAKCEW5FYKEA) (dec_false factQFWGEUPRSWWL) (dec_false fact6VWZQMU4B3KE) (dec_false fact34I2C4QJ52PM) (dec_false fact2SL22MZLW3GK) (dec_false factWASOPCNY4S73) (dec_true factV57ZJMZMMMFA) (dec_true factPR3JJMHK6PJA) (dec_false factBUWN5UODIR26) (dec_false factQR3NL7IWTDTO) (dec_false factWDPP6TLBMAQA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, factFFICHA6AUOJW, realises31⟩
-- 00110010011100000001000: right-order-integers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨Shared01.factIYWGLVPZGCOI, Shared01.factNQLT7OLT2G5I, Shared01.fact2GQJWAZSM2EO, Shared01.factWWVGM5OLRIDM, Shared01.factWMKASNDA4PTP, Shared01.fact3YIV6YFKUHWB, Shared01.factXWGZ7EMFAFH6, factXUO7HK4QIRXI, factWCHMJ5QUSPIX, Shared01.factZEUS3VS4M4W5, Shared01.fact5SD6HVQIKWQQ, Shared01.factTHT3GLHV6ZFE, Shared01.factAPPI3QHSIYZY, Shared01.factVUAGT3M6NNW3, factZOPUXOIX444Q, fact6ZV3CZ7MFARG, Shared01.fact7VT7ZTXDM3YF, Shared01.factL3NYZXRXNYJP, Shared01.factHRAXUX5YIX7D, Shared01.factTEDZYHMKBGX3, Shared01.factOD5M4U5DSVIS, Shared01.fact2JODTALIJVRX, Shared01.factO7FOLWBN6ENG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false Shared01.factIYWGLVPZGCOI) (dec_false Shared01.factNQLT7OLT2G5I) (dec_true Shared01.fact2GQJWAZSM2EO) (dec_true Shared01.factWWVGM5OLRIDM) (dec_false Shared01.factWMKASNDA4PTP) (dec_false Shared01.fact3YIV6YFKUHWB) (dec_true Shared01.factXWGZ7EMFAFH6) (dec_false factXUO7HK4QIRXI) (dec_false factWCHMJ5QUSPIX) (dec_true Shared01.factZEUS3VS4M4W5) (dec_true Shared01.fact5SD6HVQIKWQQ) (dec_true Shared01.factTHT3GLHV6ZFE) (dec_false Shared01.factAPPI3QHSIYZY) (dec_false Shared01.factVUAGT3M6NNW3) (dec_false factZOPUXOIX444Q) (dec_false fact6ZV3CZ7MFARG) (dec_false Shared01.fact7VT7ZTXDM3YF) (dec_false Shared01.factL3NYZXRXNYJP) (dec_false Shared01.factHRAXUX5YIX7D) (dec_true Shared01.factTEDZYHMKBGX3) (dec_false Shared01.factOD5M4U5DSVIS) (dec_false Shared01.fact2JODTALIJVRX) (dec_false Shared01.factO7FOLWBN6ENG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, Shared01.factB7GT73JWASWC, realises32⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨Shared01.fact2ESYDIVR5OIA, Shared01.factNR2V3EE7O2ON, Shared01.factK6FTKESJBT67, Shared01.fact54MAI3LKEJGR, Shared01.fact4STSRSDFCY5H, Shared01.factKJPFKHJNOJMN, Shared01.factOCQZJXH2HSWS, fact42ZW6AGZULL7, fact5NSYF5R4Z6BP, Shared01.factIO3Y4VNXLIKJ, Shared01.factXNK2ZA4GSW3G, Shared01.factAJINTHBP4JE7, factGJG3TZJZ6MSC, factXVWIPYMPWY7N, fact7ANK7WXQC7HX, factHPCUB4P3GTYH, Shared01.factOPMNS5YWHT5I, fact4USDEK3H362D, Shared01.factNEHN2ICPOTXH, factIZH7QU7VBNJY, factQ2OG5U6Z4SJI, Shared01.factBZWODSYGUMSS, Shared01.factDKQTO2OOPHGS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false Shared01.fact2ESYDIVR5OIA) (dec_false Shared01.factNR2V3EE7O2ON) (dec_true Shared01.factK6FTKESJBT67) (dec_false Shared01.fact54MAI3LKEJGR) (dec_false Shared01.fact4STSRSDFCY5H) (dec_false Shared01.factKJPFKHJNOJMN) (dec_true Shared01.factOCQZJXH2HSWS) (dec_false fact42ZW6AGZULL7) (dec_false fact5NSYF5R4Z6BP) (dec_true Shared01.factIO3Y4VNXLIKJ) (dec_true Shared01.factXNK2ZA4GSW3G) (dec_true Shared01.factAJINTHBP4JE7) (dec_false factGJG3TZJZ6MSC) (dec_false factXVWIPYMPWY7N) (dec_false fact7ANK7WXQC7HX) (dec_false factHPCUB4P3GTYH) (dec_false Shared01.factOPMNS5YWHT5I) (dec_false fact4USDEK3H362D) (dec_false Shared01.factNEHN2ICPOTXH) (dec_true factIZH7QU7VBNJY) (dec_false factQ2OG5U6Z4SJI) (dec_false Shared01.factBZWODSYGUMSS) (dec_false Shared01.factDKQTO2OOPHGS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, Shared01.factMNYLECT6UHUE, realises78⟩
-- 00000000001000100000000: sum(alexandroff-duplicate-cantor, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨factRFNZ6P5CDZ6G, factEIXODZXBBPOR, factJSDWGKUYSDMQ, fact5T5OUQNIZHTZ, factH243WUHX6YQO, fact5UVOTNMRHKVM, factLMFLBZDNJZVW, factT3T27JILDONP, factY2TO76KM3ARR, factPG5QUTG5XACR, factZDNFT43MX2EO, factA7VA2XOQBU3D, factRVUTEKBPXTDQ, fact62DKNFJ6MF44, factLBJ34MGTJEXQ, factZWHCDTM3JWBZ, factWF4TDCJSAUY5, factC5OZ2N2BBLQ2, factOFSRFKTPSK2B, fact7N55Z5TUQSNZ, factSZ7DI6VKT35R, factKHUJALIU73T6, factNR2KNRG3F3L5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false factRFNZ6P5CDZ6G) (dec_false factEIXODZXBBPOR) (dec_false factJSDWGKUYSDMQ) (dec_false fact5T5OUQNIZHTZ) (dec_false factH243WUHX6YQO) (dec_false fact5UVOTNMRHKVM) (dec_false factLMFLBZDNJZVW) (dec_false factT3T27JILDONP) (dec_false factY2TO76KM3ARR) (dec_false factPG5QUTG5XACR) (dec_true factZDNFT43MX2EO) (dec_false factA7VA2XOQBU3D) (dec_false factRVUTEKBPXTDQ) (dec_false fact62DKNFJ6MF44) (dec_true factLBJ34MGTJEXQ) (dec_false factZWHCDTM3JWBZ) (dec_false factWF4TDCJSAUY5) (dec_false factC5OZ2N2BBLQ2) (dec_false factOFSRFKTPSK2B) (dec_false fact7N55Z5TUQSNZ) (dec_false factSZ7DI6VKT35R) (dec_false factKHUJALIU73T6) (dec_false factNR2KNRG3F3L5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, factMMYY7B4PS7LZ, realises95⟩
-- 00000100001000100010000: sum(four-point-crown, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨factSVIBL5AXG2ZJ, factB3OOKY2KXGFI, factQLV6X22RUPQV, factJRDCVADVXBII, factLT33QWUYWTLK, factWUPS3DKWM5PL, fact3NN5LSOYXXWK, factB7XG3BJ2HK2U, factIOXQH3456ZR5, factTAUCIFCPYXBW, factKPYJCJL3YOAM, factGIHDLIGL5SVC, factY2H7L6UG3PEH, factHADEWE5SOZOE, factLUIF5OOJLKSZ, factE3CGVL4TL3SH, factIBJ6LMCBX45G, factRQSZLY23R5DY, factPGPV3BPO24M7, factF2LXY2DQ4EOP, factTXFCJCM7CN7Y, factCIETC6MVFUQD, factOY3HAURU73KX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (279584 : Nat).testBit i.val) :=
  Core.mk_realises 279584 (dec_false factSVIBL5AXG2ZJ) (dec_false factB3OOKY2KXGFI) (dec_false factQLV6X22RUPQV) (dec_false factJRDCVADVXBII) (dec_false factLT33QWUYWTLK) (dec_true factWUPS3DKWM5PL) (dec_false fact3NN5LSOYXXWK) (dec_false factB7XG3BJ2HK2U) (dec_false factIOXQH3456ZR5) (dec_false factTAUCIFCPYXBW) (dec_true factKPYJCJL3YOAM) (dec_false factGIHDLIGL5SVC) (dec_false factY2H7L6UG3PEH) (dec_false factHADEWE5SOZOE) (dec_true factLUIF5OOJLKSZ) (dec_false factE3CGVL4TL3SH) (dec_false factIBJ6LMCBX45G) (dec_false factRQSZLY23R5DY) (dec_true factPGPV3BPO24M7) (dec_false factF2LXY2DQ4EOP) (dec_false factTXFCJCM7CN7Y) (dec_false factCIETC6MVFUQD) (dec_false factOY3HAURU73KX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (279584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, factY7G4LLUCEZCN, realises140⟩
-- 00000100001010000010000: sum(four-point-crown, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) := ⟨factTZ6WLDNSMHGV, factUPP2JXHBDZJV, factPVOYMMIVNM2I, factSX27LSPUMLZU, factZXJGLVOA5KKD, factMUX6DIXDC4JN, factM4CGJ7FKX4UJ, factALX6VAF45D2J, fact3OZDIWTIEH4R, factBAS4LONXH7YG, factNUTEM7BLS7ZO, fact7PQM2R3WOZCY, fact2PQ4SA37NBNG, factNLL5KL7STA5H, factQDVEFX7UOLSJ, fact3Z4JRNFEGRVU, factGPMKFUHYJ2SH, factD7LVZHVXHJD3, factUY4APVNY4QM3, factIDXCZZX2CGWM, factWJPBNHXGQ34C, fact4ADPZSNCNFBQ, factLZ7VBREXGZYD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)) = (fun i ↦ (267296 : Nat).testBit i.val) :=
  Core.mk_realises 267296 (dec_false factTZ6WLDNSMHGV) (dec_false factUPP2JXHBDZJV) (dec_false factPVOYMMIVNM2I) (dec_false factSX27LSPUMLZU) (dec_false factZXJGLVOA5KKD) (dec_true factMUX6DIXDC4JN) (dec_false factM4CGJ7FKX4UJ) (dec_false factALX6VAF45D2J) (dec_false fact3OZDIWTIEH4R) (dec_false factBAS4LONXH7YG) (dec_true factNUTEM7BLS7ZO) (dec_false fact7PQM2R3WOZCY) (dec_true fact2PQ4SA37NBNG) (dec_false factNLL5KL7STA5H) (dec_false factQDVEFX7UOLSJ) (dec_false fact3Z4JRNFEGRVU) (dec_false factGPMKFUHYJ2SH) (dec_false factD7LVZHVXHJD3) (dec_true factUY4APVNY4QM3) (dec_false factIDXCZZX2CGWM) (dec_false factWJPBNHXGQ34C) (dec_false fact4ADPZSNCNFBQ) (dec_false factLZ7VBREXGZYD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)), inferInstance, factMTVMRSG7NMWO, realises144⟩
-- 00000100001010001010000: sum(cofinite-naturals, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) := ⟨factK5PCWBASY3GD, factRF3OPO5HU4JP, factNAGRS5GASO6X, factVITDCH5LDRBZ, factUX7YFIZZATS7, factOOZB5UEDHFY3, factFU7653SWJMQO, factZJ3I2RENOI5M, fact2GFIISMMFZHO, factVQNHEDQV3PDI, factUJNLJ4WJ6U4J, fact7QIIYDTCHV5T, factAVG25VTTH4TG, factMHJKV7AGVPZX, fact7FGJ5OUG57TG, factKDBYOROBPZ4P, fact2LRVJFMU6O7G, factDPSLEV4JOFEG, factKKKK3WDI3F4F, factKEF652QBMK4C, factK346WUNCRTEY, factDKFF6RELA3V3, factXEBZ7K6Y26LY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)) = (fun i ↦ (332832 : Nat).testBit i.val) :=
  Core.mk_realises 332832 (dec_false factK5PCWBASY3GD) (dec_false factRF3OPO5HU4JP) (dec_false factNAGRS5GASO6X) (dec_false factVITDCH5LDRBZ) (dec_false factUX7YFIZZATS7) (dec_true factOOZB5UEDHFY3) (dec_false factFU7653SWJMQO) (dec_false factZJ3I2RENOI5M) (dec_false fact2GFIISMMFZHO) (dec_false factVQNHEDQV3PDI) (dec_true factUJNLJ4WJ6U4J) (dec_false fact7QIIYDTCHV5T) (dec_true factAVG25VTTH4TG) (dec_false factMHJKV7AGVPZX) (dec_false fact7FGJ5OUG57TG) (dec_false factKDBYOROBPZ4P) (dec_true fact2LRVJFMU6O7G) (dec_false factDPSLEV4JOFEG) (dec_true factKKKK3WDI3F4F) (dec_false factKEF652QBMK4C) (dec_false factK346WUNCRTEY) (dec_false factDKFF6RELA3V3) (dec_false factXEBZ7K6Y26LY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (332832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)), inferInstance, factMU3LICQKGCOJ, realises146⟩
-- 00000100001010100000000: sum(four-point-crown, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact7XIHSDK6GWFV, factOQ3BZV3OQEXO, factAP5XMOQHM7PO, factTAJSJMADAVZS, factNNPYJ2YSCHI5, factE4N4IE57DYPG, factQ52I6E2FR7QE, factZVRNIMQF5O4Z, factEJZO6DPKVW2I, factTB4MF3SSVJKO, factXWG6NKJF2TVU, fact3L4BEXPTZHJK, factNWBSFC5MVOBG, factZ2UQMBXBXODJ, factZ5W3P2ET3TJE, fact4UUB4FINAFLU, factNYRMZEJ4ODJ3, fact2XAI7I3BYPFE, factJYS6JL5TMJDG, fact3745PJ223ENG, factBTL5X5UZO5GB, factVV2NSB44IIM5, fact5GT7UGPYPZN4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (21536 : Nat).testBit i.val) :=
  Core.mk_realises 21536 (dec_false fact7XIHSDK6GWFV) (dec_false factOQ3BZV3OQEXO) (dec_false factAP5XMOQHM7PO) (dec_false factTAJSJMADAVZS) (dec_false factNNPYJ2YSCHI5) (dec_true factE4N4IE57DYPG) (dec_false factQ52I6E2FR7QE) (dec_false factZVRNIMQF5O4Z) (dec_false factEJZO6DPKVW2I) (dec_false factTB4MF3SSVJKO) (dec_true factXWG6NKJF2TVU) (dec_false fact3L4BEXPTZHJK) (dec_true factNWBSFC5MVOBG) (dec_false factZ2UQMBXBXODJ) (dec_true factZ5W3P2ET3TJE) (dec_false fact4UUB4FINAFLU) (dec_false factNYRMZEJ4ODJ3) (dec_false fact2XAI7I3BYPFE) (dec_false factJYS6JL5TMJDG) (dec_false fact3745PJ223ENG) (dec_false factBTL5X5UZO5GB) (dec_false factVV2NSB44IIM5) (dec_false fact5GT7UGPYPZN4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, factA6D5DOHBXLMW, realises148⟩
-- 00000100001010101000000: sum(cofinite-naturals, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨factEERDZPZJBQAU, factIMMY4X4SO7C5, factBNAKNKZWL5VV, factL7J2WUBKVNHK, factDRLI6GYG65RS, factO4O45YSX6TI5, factWRII5UFX4EQN, factNBVBRLQHMUQK, fact5I5CD3MXQXKH, factNEDK2HLQWAAU, fact4U4RLXVUFDJD, fact25N34UVZHWJG, factWGNWLADVGW4Z, factURPX3BOLQLHS, fact3GF2QLCNAVNA, factX3TYG73IQBEI, factTTEQNJPZVBOD, factECEKC6Y6JJBS, factJUWFPXCFKEKU, factO6XMWHVAVGWH, factLELGRKYX6FZD, fact6MQMWA7XO35N, factZJ3MISUOSDAM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (87072 : Nat).testBit i.val) :=
  Core.mk_realises 87072 (dec_false factEERDZPZJBQAU) (dec_false factIMMY4X4SO7C5) (dec_false factBNAKNKZWL5VV) (dec_false factL7J2WUBKVNHK) (dec_false factDRLI6GYG65RS) (dec_true factO4O45YSX6TI5) (dec_false factWRII5UFX4EQN) (dec_false factNBVBRLQHMUQK) (dec_false fact5I5CD3MXQXKH) (dec_false factNEDK2HLQWAAU) (dec_true fact4U4RLXVUFDJD) (dec_false fact25N34UVZHWJG) (dec_true factWGNWLADVGW4Z) (dec_false factURPX3BOLQLHS) (dec_true fact3GF2QLCNAVNA) (dec_false factX3TYG73IQBEI) (dec_true factTTEQNJPZVBOD) (dec_false factECEKC6Y6JJBS) (dec_false factJUWFPXCFKEKU) (dec_false factO6XMWHVAVGWH) (dec_false factLELGRKYX6FZD) (dec_false fact6MQMWA7XO35N) (dec_false factZJ3MISUOSDAM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, factJP2VLYQ65KSB, realises150⟩
-- 00000100001010101100000: fortissimo-aleph-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (T2Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(PreconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) := ⟨factXBNDTZNKYIHX, factEXGVGN6GHJFH, factE4V5FZWHSMDQ, factXF6VMQZTXFKL, factPT55GGEDZ2XW, factCWNNNLZOYWDF, factYSAR7LBR25PS, fact6HFEKOD7BQGM, factY424COSA7ETR, factATOXEMGV3SCQ, factLYBRKTEKM2ZO, factFPR6QWK6MK7C, factEFNOPSCNWHBY, factQILRTZ7KBHIV, factITR2JOLENQRX, factAA7BB3YCPVWC, fact3FAYSWRUQJRR, factMXIRPPEUZXHA, factBETUIDY7RZDG, factSKEU67UWDSVN, factUY7AOQYYPCBX, factLH46XJGXJGWR, factME3ZTXGWTM6O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = (fun i ↦ (218144 : Nat).testBit i.val) :=
  Core.mk_realises 218144 (dec_false factXBNDTZNKYIHX) (dec_false factEXGVGN6GHJFH) (dec_false factE4V5FZWHSMDQ) (dec_false factXF6VMQZTXFKL) (dec_false factPT55GGEDZ2XW) (dec_true factCWNNNLZOYWDF) (dec_false factYSAR7LBR25PS) (dec_false fact6HFEKOD7BQGM) (dec_false factY424COSA7ETR) (dec_false factATOXEMGV3SCQ) (dec_true factLYBRKTEKM2ZO) (dec_false factFPR6QWK6MK7C) (dec_true factEFNOPSCNWHBY) (dec_false factQILRTZ7KBHIV) (dec_true factITR2JOLENQRX) (dec_false factAA7BB3YCPVWC) (dec_true fact3FAYSWRUQJRR) (dec_true factMXIRPPEUZXHA) (dec_false factBETUIDY7RZDG) (dec_false factSKEU67UWDSVN) (dec_false factUY7AOQYYPCBX) (dec_false factLH46XJGXJGWR) (dec_false factME3ZTXGWTM6O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, factRORN34PLDK6R, realises152⟩
-- 00100000001010000001000: closed-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨factSBKSTTJV2H7D, factA6OUWJ6L4MBM, factUBDTUUFRCEUR, factQZZ2VL6WPFW5, fact65JCTUBXSRIM, factDOF4EKIXBDX7, factAU6RQR2R5PFQ, factSKUXA5J3F3SH, factOZSVLFVKBMI7, factOKXRCDKVHYSB, factPQ26F347NWPH, factLHR22ALA64RA, factIEQEQKXRFQUL, factIROGGCKVB5MJ, factZPHZ3WAHMGS3, factFNIJWIS2Z6AF, factP4I2SY6US2DM, factEBCY6WUALXEF, factU5W7EZZAZRVS, factGAV46SJMQWX2, fact3SCAKWJ26T4G, fact57KP67SZQCEW, factX62GA5BSZUY6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (529412 : Nat).testBit i.val) :=
  Core.mk_realises 529412 (dec_false factSBKSTTJV2H7D) (dec_false factA6OUWJ6L4MBM) (dec_true factUBDTUUFRCEUR) (dec_false factQZZ2VL6WPFW5) (dec_false fact65JCTUBXSRIM) (dec_false factDOF4EKIXBDX7) (dec_false factAU6RQR2R5PFQ) (dec_false factSKUXA5J3F3SH) (dec_false factOZSVLFVKBMI7) (dec_false factOKXRCDKVHYSB) (dec_true factPQ26F347NWPH) (dec_false factLHR22ALA64RA) (dec_true factIEQEQKXRFQUL) (dec_false factIROGGCKVB5MJ) (dec_false factZPHZ3WAHMGS3) (dec_false factFNIJWIS2Z6AF) (dec_false factP4I2SY6US2DM) (dec_false factEBCY6WUALXEF) (dec_false factU5W7EZZAZRVS) (dec_true factGAV46SJMQWX2) (dec_false fact3SCAKWJ26T4G) (dec_false fact57KP67SZQCEW) (dec_false factX62GA5BSZUY6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529412 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact6J7BALSMRTOJ, realises166⟩
-- 11111100000010101111000: large-rigid-dyadic-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (TopologyByExample.RigidSpace TopologyByExample.RigidCubeQuotient.Continuum) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidCubeQuotient.Continuum) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidCubeQuotient.Continuum) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidCubeQuotient.Continuum) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidCubeQuotient.Continuum) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (T1Space TopologyByExample.RigidCubeQuotient.Continuum) ∧ (T2Space TopologyByExample.RigidCubeQuotient.Continuum) ∧ (CompactSpace TopologyByExample.RigidCubeQuotient.Continuum) ∧ (PreconnectedSpace TopologyByExample.RigidCubeQuotient.Continuum) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(DiscreteTopology TopologyByExample.RigidCubeQuotient.Continuum)) ∧ (¬(Finite TopologyByExample.RigidCubeQuotient.Continuum)) := ⟨factRUWHGC5W4KW2, factMMDGO6G3FWG7, factGUUJ3CQBMTMK, factVXUEYKXJZAWE, fact2XXZ6HBGO4E2, factLW27U25EWN7V, fact535JAVXV6INR, factCRIMZBH47PSR, factJWIKZVS5G7OC, factHT7Y6I6CKTFI, factK2QCKC2W5HTC, fact6AQERSDOT4US, fact2QIJDJKDXQ57, factYXK3HNAJW2MB, factE3OKCIBVHVKP, factAG577UUAZCL7, factVSNFI2NOO72N, factP4VNSDND7XLK, factP6TZ2MSWQDAM, factUJZPBMW2A2MM, factMTCPLFCPD37Q, factXWHHBENA2WQG, factCBF2U2GPU7F2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow (TopologyByExample.RigidCubeQuotient.Continuum) = (fun i ↦ (1003583 : Nat).testBit i.val) :=
  Core.mk_realises 1003583 (dec_true factRUWHGC5W4KW2) (dec_true factMMDGO6G3FWG7) (dec_true factGUUJ3CQBMTMK) (dec_true factVXUEYKXJZAWE) (dec_true fact2XXZ6HBGO4E2) (dec_true factLW27U25EWN7V) (dec_false fact535JAVXV6INR) (dec_false factCRIMZBH47PSR) (dec_false factJWIKZVS5G7OC) (dec_false factHT7Y6I6CKTFI) (dec_false factK2QCKC2W5HTC) (dec_false fact6AQERSDOT4US) (dec_true fact2QIJDJKDXQ57) (dec_false factYXK3HNAJW2MB) (dec_true factE3OKCIBVHVKP) (dec_false factAG577UUAZCL7) (dec_true factVSNFI2NOO72N) (dec_true factP4VNSDND7XLK) (dec_true factP6TZ2MSWQDAM) (dec_true factUJZPBMW2A2MM) (dec_false factMTCPLFCPD37Q) (dec_false factXWHHBENA2WQG) (dec_false factCBF2U2GPU7F2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1003583 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidCubeQuotient.Continuum), inferInstance, factKV6655XNVV3L, realises211⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
