/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealLine
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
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
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CpDefinitions
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
import TopologyByExample.Theorems.LocalHomotopy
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.RealEmbeddings
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalities
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp7L5R74EVPCIY := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev spTBE33IKF6NFF := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev spAJM2KKZ7372Q := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev spSGM2I4T2YWCD := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)
private noncomputable abbrev spGVG4ABRBV23F := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev spWV6V77O2AEYY := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)
private noncomputable abbrev spZ62S2ITJGXXE := (Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)
private noncomputable abbrev spNB7GRT3EFULB := TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))
private noncomputable abbrev sp52BTJKWQ77GQ := (ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev spF7PAIEFFWAVZ := TopologyByExample.OpenExtension ℚ
private theorem factNLIFIDWRP3L3 : ¬(TopologyByExample.RigidSpace (spF7PAIEFFWAVZ)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factTRGBMFEKJIF7 («conditional_rule.open-extension-rigid» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h4 : Nonempty ℚ := inferInstance
  exact h4
private theorem factNZKNQDS5CGEB : ¬(TopologyByExample.HomogeneousSpace (spF7PAIEFFWAVZ)) :=
  have _h5 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem factBKKQUDO44Y4I : ¬(TopologyByExample.BihomogeneousSpace (spF7PAIEFFWAVZ)) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factENNFTIYRK4HG Shared00.factKYXBGPYB3NBG (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spF7PAIEFFWAVZ)))
private theorem factL5YPDPMSHJPM : ParacompactSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
private theorem factGQNWWNANQCUY : ¬(PreirreducibleSpace ℚ) :=
  propLogic7P4VMALEVM6E _ _ _ factL5YPDPMSHJPM Shared00.factTHHTKWQCMWS4 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (ℚ)))
private theorem factFOHRQCTYYPKX : ¬(PreirreducibleSpace (spF7PAIEFFWAVZ)) :=
  propLogic65OWCPMFE6TS _ _ factGQNWWNANQCUY («conditional_rule.open-extension-hyperconnected» (X := (ℚ)))
private theorem factV2ZS5NZT63XT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spF7PAIEFFWAVZ)) :=
  propLogicMOXRQAPASZVF _ _ _ Shared00.factGYVFI67YXR6J factFOHRQCTYYPKX (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spF7PAIEFFWAVZ)) (h2 := h2))
private theorem factBNEENAAOUAMF : ¬(TopologyByExample.UniquelyHomogeneousSpace (spF7PAIEFFWAVZ)) :=
  propLogicBTI3WTX5LYSO _ _ factNZKNQDS5CGEB (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spF7PAIEFFWAVZ)))
private theorem factWCPGSTKRZGPG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spF7PAIEFFWAVZ)) :=
  have _h20 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicQA3ETDHLA3MO _ _ Shared00.factE5SETYVESSJA («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem factEBFZDEN37KHR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spF7PAIEFFWAVZ)) :=
  propLogicHSOW4744KAQM _ _ Shared00.factSWELPNVOAP3U (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spF7PAIEFFWAVZ)))
private theorem factKHWG3OY4FE6X : PreconnectedSpace (spF7PAIEFFWAVZ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem factOJ2A6VYGELRQ : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact56GGCFABID5C : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factDFQWE6BEEUNS («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact6OZ3WTSMZIGH : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factNBOD5V3M76RA («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem factXLLBYS5MFQMK : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factJ2ITZT25VVIK («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem factZWE7O3GXEBS7 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factQWG33HFA5PGD («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem factGRM6OWOKXTJR : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
private theorem factSZK62QEXEFSH : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
private theorem factFH3OWNN27C3T : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27A7SAUGIGCQ _ _ factSZK62QEXEFSH (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (ℝ)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h39 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h41 : Nonempty Unit := inferInstance
  exact h41
private theorem factKTRN64VYEQCK : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h40 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h42 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicFGAWVRMHL4KW _ _ _ _ _ Shared00.fact56263QZYBQ4A factGRM6OWOKXTJR Shared00.fact6KX7BNVQRFFG factFH3OWNN27C3T («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem factRGRRXICV6CBI : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h45 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h46 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared00.factNL6WZINCSBOQ Shared00.fact6RO6MRN2JPXT («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem factKNP7X77PS4AT : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogicHSOW4744KAQM _ _ factRGRRXICV6CBI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem factDBY6PRG5QFYJ : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h52 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h53 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem factM3SN5RYPRBPN : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem factE33BHTLPWHDT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogicYFONIEFLNX4A _ _ _ factDBY6PRG5QFYJ factM3SN5RYPRBPN (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem factB2KP4QDS4MQD : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem factZE2AL7KJUAKU : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogicLWJE4IVQAAPA _ _ _ factDBY6PRG5QFYJ factB2KP4QDS4MQD (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem factYKI22SNYFJ36 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factYLQKHMK7F6J3 Shared00.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem factRME72WFARR3M : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.fact7XPW3ZPNTAOP Shared00.factIQA5ETZ4WE6D («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem factFWYBKV4EHX2C : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h67 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h68 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicX5PQ4Y4PYM6R _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN factFH3OWNN27C3T («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem factJDSRFTM55YHQ : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factIFUZKMYVQ2NW Shared00.factJ6SKHGAGWVHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem factQAHQQ64WXGSH : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem factRDTUKPMMWG2A : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogicIRMZMUXRMMDI _ _ _ factQAHQQ64WXGSH Shared00.factMX2RCWVFLGQL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem factXPHQUCLEEUC2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogicHSOW4744KAQM _ _ factKNP7X77PS4AT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact7DBIP4Q6K5A2 : T1Space (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factX7E4JT5B7UY7 Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem factGXSJK3DMPOH4 : T2Space (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factL2R2SRW6CPR6 Shared00.fact3FCIORDIKNBW («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem factPGNZBXHWEOP6 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem factI6C4EFT4VV7J : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factJBDAY6ADIMF2 Shared00.factFMB24NQOEDL6 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact5JAO6PILYTOW : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factEHXG6KG7HX76 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem factOV7LYUMK43HV : T0Space (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factN6XS3NTYFNIT Shared00.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem factUKA7ZSVDYNBU : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
private theorem fact5SYBIEJPXV33 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared00.factCJF5HOYM4DMP Shared00.factIVJ4QCQ6ARWV (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem factTBYIF3M7OC3H : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factXHRH4IJ4M6QZ Shared00.factIXL26KKHI4A5 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem factK5V5LXORLJYG : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogicBTI3WTX5LYSO _ _ fact5SYBIEJPXV33 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem factMUFYUTYDIP7F : TopologicalSpace.SeparableSpace TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ Shared00.factBZ6KLZQAS5QG (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FourPointCrown)))
private theorem factFUYJH5MXWJOE : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogicNXLAYIACK4BU _ _ _ factMUFYUTYDIP7F Shared00.factIXL26KKHI4A5 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem factGMPN6MHKOALQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factXHRH4IJ4M6QZ Shared00.fact5OHSU2SD464C (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem factABKPCDKXFY5O : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem factYARDVZCVQUHW : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factABKPCDKXFY5O (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem factNW4X3VTRBHNH : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factABKPCDKXFY5O (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem factA7JE7IHOBE5R : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factWAYH2VUL7DBE : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact7EYCG7R23RSA : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factCB4WWIUZAGXW : WeaklyLocallyCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared00.factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem factVPLAAKWJO67M : ZeroDimensionalSpace (OnePoint ℕ) :=
  propLogicVSDGXN4GWEPC _ _ _ Shared00.factBDRKDOJASCVW factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem factYH63BDNP45YY : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.factHOXYCXMPGV2K Shared00.factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
private theorem factRIOATYKJ23KW : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ factYH63BDNP45YY («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
private theorem factKE7NWQH5YH4U : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem factMPGJMDRECSKY : ¬(LocallyPathConnectedSpace (OnePoint ℕ)) :=
  propLogic7P4VMALEVM6E _ _ _ factRIOATYKJ23KW factKE7NWQH5YH4U (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint ℕ)))
private theorem factQ6OVP5UW4C3O : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factVPLAAKWJO67M factMPGJMDRECSKY (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h125 : Nonempty (OnePoint ℕ) := inferInstance
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h128 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h128
  have h127 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h128
    exact (inferInstance))
  exact h127
private theorem factVGMTT4VKAAPM : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h126 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  have _h129 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicTFPEMK7M3Q2Y _ _ _ factQ6OVP5UW4C3O Shared00.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factB3XM65KJBPBT : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogicHSOW4744KAQM _ _ factVGMTT4VKAAPM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact2TXSVZJZ4NG7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factB3XM65KJBPBT (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact3R4EU2USJW3A : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h137 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  have _h138 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factS7ZWTSEQLDTC : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic5AHXCUDKUIYD _ _ _ factKE7NWQH5YH4U («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factX7XNOWBZVO3T : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact3R4EU2USJW3A factS7ZWTSEQLDTC (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem factVX57ODP32XHF : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem factUL5EDFFVL2ZU : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem factDBAZM7K4SBY7 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem factCNGP723TSY47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem factFRIZUOMV3AWQ : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem factO2W4VYGXXUK7 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact6TTNLTE7KU5N : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem factJFSCS2VUIAIU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ factO2W4VYGXXUK7 Shared00.factQKYQHGSQS6WJ fact6TTNLTE7KU5N factKE7NWQH5YH4U («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factISKPSK7DR7LV : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factABKPCDKXFY5O (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact2V7QNMXKF34C : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogicPO62FX7M2V75 _ _ _ factDBAZM7K4SBY7 factISKPSK7DR7LV (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem factLEYTNCXV3O3B : T1Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem factCOZCO7SGP2OE : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogicDQ53D6FEWALC _ _ _ factLEYTNCXV3O3B Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact62R5D6IZTYWE : T2Space (OnePoint ℕ) :=
  propLogicEKXBWKHCEO2D _ _ _ Shared00.factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem factBH3OGVCHOBOM : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogicDQ53D6FEWALC _ _ _ fact62R5D6IZTYWE Shared00.factSKNEE3JBF5W7 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factV7GMMHUIXB5G : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factZGA4XCTFDWJT : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
private theorem factTDNDN6HNWWQW : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogicDQ53D6FEWALC _ _ _ factZGA4XCTFDWJT Shared00.fact3PQJRGBLGRZY («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem factABH6GLKI24U5 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factABKPCDKXFY5O (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem factI5XKYE2TLSHR : T0Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.fact653MRF5ZY6ZJ («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem factJLUPBNQC4ZY3 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogicDQ53D6FEWALC _ _ _ factI5XKYE2TLSHR Shared00.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact2ARA5NL4G2IM : ¬(TopologyByExample.RigidSpace (spWV6V77O2AEYY)) :=
  propLogicNACS6WE5I6RT _ _ _ factUKA7ZSVDYNBU («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factSDAF2PBZ4M5X : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
private theorem factCIJEUOONUF7O : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact4WAQDYPCMDYQ : Finite TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact6FADKYC7KY55 : TopologyByExample.HasCofiniteTopology TopologyByExample.ThreePointDiscrete :=
  propLogicVXPYTCAQVOBL _ _ _ factSDAF2PBZ4M5X fact4WAQDYPCMDYQ (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factQNRP5KRPUAUJ : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact6FADKYC7KY55 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factROMCOKOYY6ZD : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogicVXPYTCAQVOBL _ _ _ factCIJEUOONUF7O factQNRP5KRPUAUJ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factV4W4CFVUWXHM : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionV6Z5A7AKJSVN : Nontrivial TopologyByExample.FourPointCrown := by
  have h188 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK57AGNQ2JI7U : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h190 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h190
private theorem factQ3V6ZNWHYUO5 : TopologyByExample.FiniteHomeomorphismGroup (spWV6V77O2AEYY) :=
  have _h189 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h191 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared00.factNHK25I5ZVUSG factROMCOKOYY6ZD Shared00.fact2DZNHHLSYH3Y factV4W4CFVUWXHM («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact7VXML3AYIAKS : TopologyByExample.CountableEndomorphisms TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factORW4JCE4BICN : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact7VXML3AYIAKS (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factBCWMT3KN5V4H : TopologyByExample.CountableHomeomorphismGroup (spWV6V77O2AEYY) :=
  have _h198 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h199 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared00.factNHK25I5ZVUSG factROMCOKOYY6ZD Shared00.factHYKIANKDYLYO factORW4JCE4BICN («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factTMBKODIPO373 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
private theorem factYV3LLRT63O2D : ¬(TopologyByExample.AbelianHomeomorphismGroup (spWV6V77O2AEYY)) :=
  propLogicJTINVRQPEKBV _ _ _ factTMBKODIPO373 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factUASYWSYX2TAT : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factV4W4CFVUWXHM (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact5MLJRVJO52OJ : TopologyByExample.TorsionHomeomorphismGroup (spWV6V77O2AEYY) :=
  have _h206 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h207 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared00.factNHK25I5ZVUSG factROMCOKOYY6ZD Shared00.factNJUNQZ2YFFGK factUASYWSYX2TAT («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factRYZ3RF3L54AU : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact75I57LZYRABZ : TopologyByExample.CompactOpenHomeoGroup (spWV6V77O2AEYY) :=
  have _h212 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h213 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared00.factNHK25I5ZVUSG factROMCOKOYY6ZD Shared00.factYGHIXWDPNMXY factRYZ3RF3L54AU («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factYXP5YI2UKT3Q : ¬(TopologyByExample.HomogeneousSpace (spWV6V77O2AEYY)) :=
  have _h216 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h217 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factNHK25I5ZVUSG factROMCOKOYY6ZD («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact3UMCGYROPJMU : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factCIJEUOONUF7O (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factVCGZMBKLXTP4 : T0Space (spWV6V77O2AEYY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXHRH4IJ4M6QZ fact3UMCGYROPJMU («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factH2GSM7V3J637 : ¬(T1Space (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factG5JOY62SMVNL : ¬(TopologyByExample.BihomogeneousSpace (spWV6V77O2AEYY)) :=
  propLogicNXLAYIACK4BU _ _ _ factVCGZMBKLXTP4 factH2GSM7V3J637 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spWV6V77O2AEYY)))
private theorem fact5YK2K734KPBJ : ¬(TopologyByExample.SemiregularSpace (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factWOHSM52RAAHT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spWV6V77O2AEYY)) :=
  propLogicMOXRQAPASZVF _ _ _ factH2GSM7V3J637 fact5YK2K734KPBJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spWV6V77O2AEYY)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionT2MQL6PXSS4D : Nonempty TopologyByExample.FourPointCrown := by
  have h233 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h233
private theorem factWWIFOAC5SCID : ¬(PreconnectedSpace (spWV6V77O2AEYY)) :=
  have _h234 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h235 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact5FTNA633RIIO : ¬(DiscreteTopology (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIVJ4QCQ6ARWV («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factRTUWT6TCW3RD : ¬(TopologyByExample.UniquelyHomogeneousSpace (spWV6V77O2AEYY)) :=
  propLogicLWJE4IVQAAPA _ _ _ factWWIFOAC5SCID fact5FTNA633RIIO (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spWV6V77O2AEYY)) (h2 := h2))
private theorem fact2LSAG477G2VW : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact2UKKGO4OJB7U : TopologyByExample.FinitelyManyOrbitsSpace (spWV6V77O2AEYY) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factL2OVGAPPLGFR fact2LSAG477G2VW (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factZSR7GCUGRB6H : ¬(TopologyByExample.OpenOrbitsSpace (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factTFE5L26QJBME : 3 ≤ Cardinal.mk TopologyByExample.ThreePointDiscrete := by rw [TopologyByExample.SmallCardinalities.fin_three]
private theorem factDVV5S4OU5EL6 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic5WFBFOOQH3TN _ _ factTFE5L26QJBME (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (TopologyByExample.ThreePointDiscrete)) (h1 := h1))
private theorem factAFY5EKNV56VH : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogicZZGHTQPGM6GV _ _ _ factSDAF2PBZ4M5X factDVV5S4OU5EL6 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factAGJ6ORQWCWTB : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spWV6V77O2AEYY)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factXYBZ3O7LXMQV factAFY5EKNV56VH («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factZN7XNJU537HD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factEAQLNQPGDC4K : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factJFKPCECLGYMN : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWV6V77O2AEYY)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared00.factBZ6KLZQAS5QG factEAQLNQPGDC4K Shared00.factCJF5HOYM4DMP Shared00.factIVJ4QCQ6ARWV («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factCPZGZIGY3OIZ : ¬(CompletelyRegularSpace (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factLS2S7H4ULLM4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWV6V77O2AEYY)) :=
  propLogicHSOW4744KAQM _ _ factCPZGZIGY3OIZ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spWV6V77O2AEYY)))
private theorem fact4AW2VHLJXECI : ¬(T2Space (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factMBYX262O5IPR : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact2LVFY2IIJETT : CompactSpace (spWV6V77O2AEYY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZYAIY5AKYIML factMBYX262O5IPR («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factWBB4X4F6OCHI : ¬(TopologicalSpace.MetrizableSpace (spWV6V77O2AEYY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factCLUF4UKRXEOE : Finite (spWV6V77O2AEYY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWURFYKNVL554 fact4WAQDYPCMDYQ («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factWVQUVMT47337 : ¬(TopologyByExample.RigidSpace (sp52BTJKWQ77GQ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factO7IG6HT3G27Q : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp52BTJKWQ77GQ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factL5VNAXCLCIAP : ¬(TopologyByExample.CountableHomeomorphismGroup (sp52BTJKWQ77GQ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factRUDKKHA2JPTL : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp52BTJKWQ77GQ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factNKB4QAXN5FOS : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp52BTJKWQ77GQ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factAKVMM5MNAB7D : ¬(TopologyByExample.CompactOpenHomeoGroup (sp52BTJKWQ77GQ)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factKP2LYYOEKYBM («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2NHLIQFXJ7N : Nonempty (spF7PAIEFFWAVZ) := by
  have h286 : Nonempty (spF7PAIEFFWAVZ) := inferInstance
  exact h286
private theorem factABDCEEVXMFX4 : ¬(TopologyByExample.HomogeneousSpace (sp52BTJKWQ77GQ)) :=
  have _h285 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h287 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact276S4DMEXZMQ Shared00.factN42FS2TFDE5C («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factKD3ECQGBXM5K : T0Space (sp52BTJKWQ77GQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact653MRF5ZY6ZJ Shared00.factENNFTIYRK4HG («conditional_rule.sum-t0» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factYLJSJVCUWS7A : ¬(T1Space (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKYXBGPYB3NBG («conditional_rule.sum-t1» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factDPFKN72QKLXK : ¬(TopologyByExample.BihomogeneousSpace (sp52BTJKWQ77GQ)) :=
  propLogicNXLAYIACK4BU _ _ _ factKD3ECQGBXM5K factYLJSJVCUWS7A (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp52BTJKWQ77GQ)))
private theorem factGFA2NA6Z3W2W : ¬(T2Space (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGYVFI67YXR6J («conditional_rule.sum-t2» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factPUJ4AP47GXCP : ¬(PreirreducibleSpace (sp52BTJKWQ77GQ)) :=
  have _h299 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h300 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factJ2C36F2OQ47U : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp52BTJKWQ77GQ)) :=
  propLogicMOXRQAPASZVF _ _ _ factGFA2NA6Z3W2W factPUJ4AP47GXCP (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (sp52BTJKWQ77GQ)) (h2 := h2))
private theorem fact6XWN2PYFE3KW : ¬(PreconnectedSpace (sp52BTJKWQ77GQ)) :=
  have _h305 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h306 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factRK2KIGITSZVP : ¬(DiscreteTopology (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCRTZ4OLCFWPG («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factN3UPGIWSOKXD : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp52BTJKWQ77GQ)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact6XWN2PYFE3KW factRK2KIGITSZVP (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp52BTJKWQ77GQ)) (h2 := h2))
private theorem factUQ52SWAZ2VJR : TopologyByExample.FinitelyManyOrbitsSpace (sp52BTJKWQ77GQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factMBKX3KC6WEL3 Shared00.factRWKLUTZMIGRK (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factIPQZTWA5HQYF : ¬(TopologyByExample.OpenOrbitsSpace (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNN73FJAYM26H («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factEH6PZYL7AF3L : TopologyByExample.HomeomorphismFixedPointProperty (sp52BTJKWQ77GQ) :=
  have _h316 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h317 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factCTO5XLHYKVY6 Shared00.factBCUPWVZCLQET («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factXAOXPTDCN4UY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYDUAXTKKHYNL («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factXFTWFXSQHF7Q : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp52BTJKWQ77GQ)) :=
  propLogicKNQCX7CQS3S3 _ _ _ _ _ _ _ Shared00.factQKYQHGSQS6WJ Shared00.factQL6XKASOJGI3 Shared00.factGZU7XC7OOFG4 Shared00.factCRTZ4OLCFWPG («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factSAJBJSGPA2AO : ¬(CompletelyRegularSpace (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSWELPNVOAP3U («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factZ5YC24VBOABX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp52BTJKWQ77GQ)) :=
  propLogicHSOW4744KAQM _ _ factSAJBJSGPA2AO (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp52BTJKWQ77GQ)))
private theorem factY2CMENPAPA3C : ¬(CompactSpace (sp52BTJKWQ77GQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem fact3VARRA6ZSTAT : ¬(TopologicalSpace.MetrizableSpace (sp52BTJKWQ77GQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factUK5OJ2ZUWPLS («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factXLNYVLYKIC7T : ¬(Finite (sp52BTJKWQ77GQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℕ)) (Y := (spF7PAIEFFWAVZ)))
private theorem factZNASGP7ZC3W7 : ¬(TopologyByExample.RigidSpace (spTBE33IKF6NFF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factFNETJB5N3XTA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factKGF3JUM4CC5W : ¬(TopologyByExample.FiniteHomeomorphismGroup (spTBE33IKF6NFF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact3VS4X3HBHCRL («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factEHWEIMM37O5P : ¬(TopologyByExample.CountableHomeomorphismGroup (spTBE33IKF6NFF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factW3AAS5KZAZNM («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factHQRXEOLU7Q46 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spTBE33IKF6NFF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factIFF6RNNSGWHQ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factOGEVI4J7EU2L : ¬(TopologyByExample.TorsionHomeomorphismGroup (spTBE33IKF6NFF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factMJTJPRGCESN4 : ¬(TopologyByExample.CompactOpenHomeoGroup (spTBE33IKF6NFF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factKP2LYYOEKYBM («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBLYAKANVLBQS : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h347 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h347
  have h348 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h347
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h348
  have h346 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h347
    let h_infinite := h348
    exact (inferInstance))
  exact h346
private theorem factCH5PUFHWN7JY : ¬(TopologyByExample.HomogeneousSpace (spTBE33IKF6NFF)) :=
  have _h349 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h350 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicWRSDH7H7KJWP _ _ _ Shared00.factDZ3YHNADYTTM Shared00.factN42FS2TFDE5C («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factP57ON7A73QCI : T0Space (spTBE33IKF6NFF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHG6SFC4PNP6K Shared00.factENNFTIYRK4HG («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem fact3D7K5LZVH6SL : ¬(T1Space (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKYXBGPYB3NBG («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem fact62HGHTRV3ZM5 : ¬(TopologyByExample.BihomogeneousSpace (spTBE33IKF6NFF)) :=
  propLogicNXLAYIACK4BU _ _ _ factP57ON7A73QCI fact3D7K5LZVH6SL (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spTBE33IKF6NFF)))
private theorem factVFUVEZHG3XBB : ¬(T2Space (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGYVFI67YXR6J («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factHZFGWRMJMDIQ : ¬(PreirreducibleSpace (spTBE33IKF6NFF)) :=
  have _h362 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h363 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factM4MFFAWP4LQN : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spTBE33IKF6NFF)) :=
  propLogicMOXRQAPASZVF _ _ _ factVFUVEZHG3XBB factHZFGWRMJMDIQ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spTBE33IKF6NFF)) (h2 := h2))
private theorem fact2FKU6B5CTF6S : ¬(PreconnectedSpace (spTBE33IKF6NFF)) :=
  have _h368 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h369 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factAOMYBXZZNL6T : ¬(DiscreteTopology (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCRTZ4OLCFWPG («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factNVKQTUY3VDFK : ¬(TopologyByExample.UniquelyHomogeneousSpace (spTBE33IKF6NFF)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact2FKU6B5CTF6S factAOMYBXZZNL6T (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spTBE33IKF6NFF)) (h2 := h2))
private theorem factZZKKFYNI554D : TopologyByExample.FinitelyManyOrbitsSpace (spTBE33IKF6NFF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact5LD7LKUB3MHQ Shared00.factRWKLUTZMIGRK (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factPNBCTBFFJGVN : ¬(TopologyByExample.OpenOrbitsSpace (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNN73FJAYM26H («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factC7EJABSMB2QM : TopologyByExample.HomeomorphismFixedPointProperty (spTBE33IKF6NFF) :=
  have _h379 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h380 : Nonempty (spF7PAIEFFWAVZ) := conditionJ2NHLIQFXJ7N
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factCTO5XLHYKVY6 Shared00.factBCUPWVZCLQET («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factZTH47W7MBTQM : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYDUAXTKKHYNL («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factPPOK2UQAA6PQ : ¬(TopologicalSpace.SeparableSpace (spTBE33IKF6NFF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factZNODWR532YCE : TopologyByExample.CountableDenseHomogeneousSpace (spTBE33IKF6NFF) :=
  propLogicCMPIRBUYC3IY _ _ factPPOK2UQAA6PQ (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spTBE33IKF6NFF)) (h1 := h1))
private theorem factXXO6JIKMDLUX : ¬(CompletelyRegularSpace (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSWELPNVOAP3U («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factT776F7T4CJVW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTBE33IKF6NFF)) :=
  propLogicHSOW4744KAQM _ _ factXXO6JIKMDLUX (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spTBE33IKF6NFF)))
private theorem fact32IFUG7KW6TX : ¬(CompactSpace (spTBE33IKF6NFF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factZI7JATOHAERU : ¬(TopologicalSpace.MetrizableSpace (spTBE33IKF6NFF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUK5OJ2ZUWPLS («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
private theorem factLK6W3HXFOXI5 : ¬(Finite (spTBE33IKF6NFF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factF7R3VDAWISQO («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spF7PAIEFFWAVZ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCTCIWAW4E7UD : Nonempty TopologyByExample.RealDirectSum := by
  have h400 : Nonempty TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.nonempty
  exact h400
private theorem factKX3SNWMGX4PO : ¬(TopologyByExample.RigidSpace (spSGM2I4T2YWCD)) :=
  have _h399 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h401 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicNACS6WE5I6RT _ _ _ Shared00.factFNETJB5N3XTA («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factUA3WZ2VVVBEW : ¬(TopologyByExample.FiniteHomeomorphismGroup (spSGM2I4T2YWCD)) :=
  have _h404 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h405 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact3VS4X3HBHCRL («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factIX7J5GWDKIF3 : ¬(TopologyByExample.CountableHomeomorphismGroup (spSGM2I4T2YWCD)) :=
  have _h408 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h409 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicNACS6WE5I6RT _ _ _ Shared00.factW3AAS5KZAZNM («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factAJ2UW45GIXJF : ¬(TopologyByExample.AbelianHomeomorphismGroup (spSGM2I4T2YWCD)) :=
  have _h412 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h413 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicNACS6WE5I6RT _ _ _ Shared00.factIFF6RNNSGWHQ («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact2SBEIIRYPJC5 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spSGM2I4T2YWCD)) :=
  have _h416 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h417 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factFOHQNXM3QYZ2 : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.cwComplexSpace
private theorem fact5YZE3QB3UG6M : T2Space TopologyByExample.RealDirectSum :=
  propLogic2ONNXVYZFURY _ _ factFOHQNXM3QYZ2 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.RealDirectSum)))
private theorem factEIBRYULAO6VC : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_compactOpenHomeoGroup
private theorem fact6OUEJG7WPBB5 : ¬(TopologyByExample.CompactOpenHomeoGroup (spSGM2I4T2YWCD)) :=
  have _h422 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicRUSYUGIJ3EIT _ _ _ _ Shared00.fact3RSABESDTSZO fact5YZE3QB3UG6M factEIBRYULAO6VC («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factW66TXUABMS6I : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.admitsTopologicalGroupStructure
private theorem factF2A2IVCM7NT5 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic2ONNXVYZFURY _ _ factW66TXUABMS6I (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem factG6OBHLMXX3FA : TopologyByExample.HomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic2ONNXVYZFURY _ _ factF2A2IVCM7NT5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem factWZQXJ3C36XYS : TopologyByExample.HomogeneousSpace (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact3WVUMIISBNIB factG6OBHLMXX3FA (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factC7I5KPK7T6WE : TopologyByExample.BihomogeneousSpace (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factOXSKYCW27TVM factF2A2IVCM7NT5 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factDJIFFXW5ZF4E : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factF7R3VDAWISQO (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factHUNAWVSWHSBA : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.fact2THHJDDUCC6Q factDJIFFXW5ZF4E (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact4E2ZSUTDJL55 : ¬(PreconnectedSpace (spSGM2I4T2YWCD)) :=
  have _h438 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h439 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogic6X4LPGK4BAIJ _ _ _ factHUNAWVSWHSBA («conditional_rule.product-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact7BQ5C6XX52X2 : ContractibleSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.contractibleSpace
private theorem factX6YO34C3BZIZ : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RealDirectSum) :=
  propLogic2ONNXVYZFURY _ _ fact7BQ5C6XX52X2 (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.RealDirectSum)))
private theorem factNJIXUYJ7KFAS : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_finiteDimensionalSpace
private theorem factMARHCYBHOXMM : ¬(TotallySeparatedSpace TopologyByExample.RealDirectSum) :=
  propLogic4UB2S7LKD7V7 _ _ _ factX6YO34C3BZIZ factNJIXUYJ7KFAS (fun _ h2 ↦ «conditional_rule.totally-separated-weakly-contractible-implies-finite-dimensional» (X := (TopologyByExample.RealDirectSum)) (h2 := h2))
private theorem factNGSYS2V7W5GZ : ¬(TotallySeparatedSpace (spSGM2I4T2YWCD)) :=
  have _h446 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h447 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicFV2LFWBCLOWO _ _ _ factMARHCYBHOXMM («conditional_rule.product-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact6ONC65NT23JV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spSGM2I4T2YWCD)) :=
  propLogicYFONIEFLNX4A _ _ _ fact4E2ZSUTDJL55 factNGSYS2V7W5GZ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spSGM2I4T2YWCD)) (h2 := h2))
private theorem factDXXOMGCKGP55 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factMTGEWKQEPDXB : ¬(TopologyByExample.UniquelyHomogeneousSpace (spSGM2I4T2YWCD)) :=
  have _h453 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h454 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.fact3WVUMIISBNIB factDXXOMGCKGP55 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factIP6OBWG35LWQ : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.stronglyLocallyHomogeneousSpace
private theorem factQYDRGV45F2DW : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogicOVQ5B3QYRHE2 _ _ factIP6OBWG35LWQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem factG5YFF45LWEKI : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogicNA4FZDH3CX7X _ _ _ factQYDRGV45F2DW factX6YO34C3BZIZ (fun _ h2 ↦ «conditional_rule.open-orbits-weakly-contractible-implies-finitely-many-orbits» (X := (TopologyByExample.RealDirectSum)) (h2 := h2))
private theorem factSHMFUCX5BTC7 : TopologyByExample.FinitelyManyOrbitsSpace (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact5LD7LKUB3MHQ factG5YFF45LWEKI (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factQ257ODJTRKLD : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact2THHJDDUCC6Q (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factO76NN7LGIBXP : TopologyByExample.OpenOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factQ257ODJTRKLD (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDDL3BJKRF26J : TopologyByExample.OpenOrbitsSpace (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ factO76NN7LGIBXP factQYDRGV45F2DW (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact5RLT5SHYEUUC : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared00.fact2THHJDDUCC6Q factDJIFFXW5ZF4E (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDG3UD6XKX37N : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spSGM2I4T2YWCD)) :=
  have _h471 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h472 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicNACS6WE5I6RT _ _ _ fact5RLT5SHYEUUC («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factDLLE2V4VMGAE : TopologyByExample.StronglyLocallyHomogeneousSpace (spSGM2I4T2YWCD) :=
  propLogicVN2ATEGMCXGG _ _ _ _ _ Shared00.fact2THHJDDUCC6Q factIP6OBWG35LWQ («conditional_rule.product-slh-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact2X76KDKT5FUN : ¬(TopologicalSpace.SeparableSpace (spSGM2I4T2YWCD)) :=
  have _h478 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicFMFBO3QBI4TO _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factUILM6CZG6DQL : TopologyByExample.CountableDenseHomogeneousSpace (spSGM2I4T2YWCD) :=
  propLogicCMPIRBUYC3IY _ _ fact2X76KDKT5FUN (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spSGM2I4T2YWCD)) (h1 := h1))
private theorem fact3NWF7KDP4Z7N : TopologyByExample.AdmitsTopologicalGroupStructure (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factR3L75QXG3GMC factW66TXUABMS6I (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factNFWSY4XRXY4I : T1Space TopologyByExample.RealDirectSum :=
  propLogicOVQ5B3QYRHE2 _ _ fact5YZE3QB3UG6M (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealDirectSum)))
private theorem factGWWAB6KCYSO5 : T1Space (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factVHQ3Z4DNMRF2 factNFWSY4XRXY4I (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factV3GFWXCFABPP : T2Space (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact3RSABESDTSZO fact5YZE3QB3UG6M (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact2KGTJFDPLAG3 : ¬(CompactSpace (spSGM2I4T2YWCD)) :=
  have _h490 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h491 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.product-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factCKCCKDKAWWXN : ¬(FirstCountableTopology TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_firstCountable
private theorem factIPHLUEIJHZ6H : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealDirectSum) :=
  propLogicBTI3WTX5LYSO _ _ factCKCCKDKAWWXN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealDirectSum)))
private theorem factUGBIQ2ZZTXUH : ¬(TopologicalSpace.MetrizableSpace (spSGM2I4T2YWCD)) :=
  have _h496 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h497 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogicFV2LFWBCLOWO _ _ _ factIPHLUEIJHZ6H («conditional_rule.product-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factLM6SA7I3Y7I2 : ¬(DiscreteTopology TopologyByExample.RealDirectSum) :=
  propLogicBTI3WTX5LYSO _ _ factEIBRYULAO6VC (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RealDirectSum)))
private theorem factTGHOOGXJ6Z37 : ¬(DiscreteTopology (spSGM2I4T2YWCD)) :=
  have _h502 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicFMFBO3QBI4TO _ _ factLM6SA7I3Y7I2 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact3QNC7MVZZ6MK : ¬(Finite (spSGM2I4T2YWCD)) :=
  have _h505 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h506 : Nonempty TopologyByExample.RealDirectSum := conditionCTCIWAW4E7UD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factF7R3VDAWISQO («conditional_rule.product-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factTLTD7AEDJTGE : T0Space TopologyByExample.RealDirectSum :=
  propLogicOVQ5B3QYRHE2 _ _ factNFWSY4XRXY4I (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealDirectSum)))
private theorem factJPCTM66NW4ZP : T0Space (spSGM2I4T2YWCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factHG6SFC4PNP6K factTLTD7AEDJTGE (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem factL7I32XJFOZHF : ¬(TopologyByExample.RigidSpace (spGVG4ABRBV23F)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFNETJB5N3XTA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factOKS2ED73MJIB : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGVG4ABRBV23F)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact3VS4X3HBHCRL («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factUXHLDNOAOZCN : ¬(TopologyByExample.CountableHomeomorphismGroup (spGVG4ABRBV23F)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factW3AAS5KZAZNM («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factHXSF5CEUM6PA : ¬(TopologyByExample.AbelianHomeomorphismGroup (spGVG4ABRBV23F)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factIFF6RNNSGWHQ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factNRAFOR66XGQV : ¬(TopologyByExample.TorsionHomeomorphismGroup (spGVG4ABRBV23F)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRNG5JAPE2NLA : Nonempty (Topology.WithUpper ℕ) := by
  have h525 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h526 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h525
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h526
  have h524 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h525
    let h_nonempty := h526
    exact (inferInstance))
  exact h524
private theorem factL25ISQZIFGBX : TopologyByExample.CompactOpenHomeoGroup (spGVG4ABRBV23F) :=
  have _h523 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h527 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factSJLJEIMQ2AVQ Shared00.factEOTKRTHPXSIE Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact2PZOK6Y3EUKT : ¬(TopologyByExample.HomogeneousSpace (spGVG4ABRBV23F)) :=
  have _h530 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h531 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factXC5ZBSVKEHAS Shared00.factYQBSQFWHFF4H («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factDQTUSFCDWK6O : T0Space (spGVG4ABRBV23F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factHG6SFC4PNP6K Shared00.fact6J6AB4EJOSYN («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact75A72F7Y6VGC : ¬(T1Space (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4GFTUJCGUGC («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factTKMOBWAOEHYH : ¬(TopologyByExample.BihomogeneousSpace (spGVG4ABRBV23F)) :=
  propLogicNXLAYIACK4BU _ _ _ factDQTUSFCDWK6O fact75A72F7Y6VGC (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spGVG4ABRBV23F)))
private theorem factJM5YVXTLSG5H : ¬(TopologyByExample.SemiregularSpace (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVYTWD7DD2G2Q («conditional_rule.sum-semiregular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factQFLOROCXSTCM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGVG4ABRBV23F)) :=
  propLogicMOXRQAPASZVF _ _ _ fact75A72F7Y6VGC factJM5YVXTLSG5H (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spGVG4ABRBV23F)) (h2 := h2))
private theorem fact5W5IMV75MPLT : ¬(PreconnectedSpace (spGVG4ABRBV23F)) :=
  have _h545 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h546 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factEOJSB2YAM7SV : ¬(DiscreteTopology (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEP43X7FUS7WX («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factTNPRZQD6OGFN : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGVG4ABRBV23F)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact5W5IMV75MPLT factEOJSB2YAM7SV (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spGVG4ABRBV23F)) (h2 := h2))
private theorem factGYSZEEIHRZMX : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spGVG4ABRBV23F)) :=
  have _h552 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h553 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factB3BM5OBHFZXW Shared00.fact4SQXT4WFTJOB («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factHZACLA3HSSRL : ¬(TopologyByExample.OpenOrbitsSpace (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOBPQDXOOEFL7 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factCYBC5K4ZYLWX : TopologyByExample.HomeomorphismFixedPointProperty (spGVG4ABRBV23F) :=
  have _h558 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h559 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factZKXEGNCDF6AW Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact6FT6AE5OLH5O : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDXAEVN2CUJIK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factPIOZVTDSPSWI : ¬(TopologicalSpace.SeparableSpace (spGVG4ABRBV23F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factEERY2J4NO2DV : TopologyByExample.CountableDenseHomogeneousSpace (spGVG4ABRBV23F) :=
  propLogicCMPIRBUYC3IY _ _ factPIOZVTDSPSWI (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spGVG4ABRBV23F)) (h1 := h1))
private theorem factYP45IT5BTTRK : ¬(CompletelyRegularSpace (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factANESE6XELUI2 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factFC6SB7VEMYV2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGVG4ABRBV23F)) :=
  propLogicHSOW4744KAQM _ _ factYP45IT5BTTRK (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spGVG4ABRBV23F)))
private theorem factYKBSCNOAOG3C : ¬(T2Space (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDTRVG5C5L56X («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factQQIBBD3M6WEN : ¬(CompactSpace (spGVG4ABRBV23F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factEUC4UYPW7WIL : ¬(TopologicalSpace.MetrizableSpace (spGVG4ABRBV23F)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZ5MJHZ4BVFKG («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem factK6E3ZO6MDOKY : ¬(Finite (spGVG4ABRBV23F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factF7R3VDAWISQO («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact74V7SIJCRSNW : ¬(TopologyByExample.RigidSpace (spAJM2KKZ7372Q)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factFNETJB5N3XTA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDPELHIJTDQLT : ¬(TopologyByExample.FiniteHomeomorphismGroup (spAJM2KKZ7372Q)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact3VS4X3HBHCRL («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factRFW6Z72N4TNT : ¬(TopologyByExample.CountableHomeomorphismGroup (spAJM2KKZ7372Q)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factW3AAS5KZAZNM («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact3TXWCFY6VRYU : ¬(TopologyByExample.AbelianHomeomorphismGroup (spAJM2KKZ7372Q)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factIFF6RNNSGWHQ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factWET3ELQWICLP : ¬(TopologyByExample.TorsionHomeomorphismGroup (spAJM2KKZ7372Q)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factV5MENIYEEOVJ : TopologyByExample.CompactOpenHomeoGroup (spAJM2KKZ7372Q) :=
  have _h590 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h591 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogic75U42VJDZFPT _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factXC5ZBSVKEHAS Shared00.factYGHIXWDPNMXY Shared00.factSJLJEIMQ2AVQ («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factA72BSVDM33GO : ¬(TopologyByExample.HomogeneousSpace (spAJM2KKZ7372Q)) :=
  have _h594 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h595 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factXC5ZBSVKEHAS («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factAXOJMWPL4NLB : T0Space (spAJM2KKZ7372Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXHRH4IJ4M6QZ Shared00.factHG6SFC4PNP6K («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factD7XKLQFT2VZY : ¬(T1Space (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factFZYR3BVZAXGZ : ¬(TopologyByExample.BihomogeneousSpace (spAJM2KKZ7372Q)) :=
  propLogicNXLAYIACK4BU _ _ _ factAXOJMWPL4NLB factD7XKLQFT2VZY (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spAJM2KKZ7372Q)))
private theorem factAPMLX4TKFJQT : ¬(TopologyByExample.SemiregularSpace (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZSODWUMPGECV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spAJM2KKZ7372Q)) :=
  propLogicMOXRQAPASZVF _ _ _ factD7XKLQFT2VZY factAPMLX4TKFJQT (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spAJM2KKZ7372Q)) (h2 := h2))
private theorem factASQOU5NBNTOE : ¬(PreconnectedSpace (spAJM2KKZ7372Q)) :=
  have _h609 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h610 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factV37PK4FQESTZ : ¬(DiscreteTopology (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIVJ4QCQ6ARWV («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factRLRAHL5J3Z5K : ¬(TopologyByExample.UniquelyHomogeneousSpace (spAJM2KKZ7372Q)) :=
  propLogicLWJE4IVQAAPA _ _ _ factASQOU5NBNTOE factV37PK4FQESTZ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spAJM2KKZ7372Q)) (h2 := h2))
private theorem factGCPE2M6XTQWK : TopologyByExample.FinitelyManyOrbitsSpace (spAJM2KKZ7372Q) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factL2OVGAPPLGFR Shared00.fact5LD7LKUB3MHQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factW7NO4MKGG32M : ¬(TopologyByExample.OpenOrbitsSpace (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factRHHPPXBRVGIH : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spAJM2KKZ7372Q)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factXYBZ3O7LXMQV fact5RLT5SHYEUUC («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factEB7YUAMUIOF6 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factMUFLFMSRUZID : ¬(TopologicalSpace.SeparableSpace (spAJM2KKZ7372Q)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factCO5VKRRL55U3 : TopologyByExample.CountableDenseHomogeneousSpace (spAJM2KKZ7372Q) :=
  propLogicCMPIRBUYC3IY _ _ factMUFLFMSRUZID (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spAJM2KKZ7372Q)) (h1 := h1))
private theorem factSKJPSZ3ILXGQ : ¬(CompletelyRegularSpace (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factBJD53X6WSTDE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spAJM2KKZ7372Q)) :=
  propLogicHSOW4744KAQM _ _ factSKJPSZ3ILXGQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spAJM2KKZ7372Q)))
private theorem factHKSS6F77G44R : ¬(T2Space (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factG7KCQ4TSEZFC : ¬(CompactSpace (spAJM2KKZ7372Q)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factPOU64PZZOM53 : ¬(TopologicalSpace.MetrizableSpace (spAJM2KKZ7372Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factJS3TB4RVMVXO : ¬(Finite (spAJM2KKZ7372Q)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factF7R3VDAWISQO («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factTEZJKMREH6CU : ¬(TopologyByExample.RigidSpace (sp7L5R74EVPCIY)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factHOOC6ICAGLFC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factCZJCYZ4YCR34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7L5R74EVPCIY)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factMHW7LCPZ676V («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factLOFO74MECAMD : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7L5R74EVPCIY)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factCEFDYPNAXD5I («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact2IDUZGBPW5FC : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7L5R74EVPCIY)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factG6VX4MAGOAPC («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact7LK57MXEAVPT : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7L5R74EVPCIY)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factS24HNYR35EMW : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared00.factUEQCI5DFHP3N Shared00.factX7PIX676BYQG (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUDPJ2WKFMHK2 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h652 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h652
private theorem factWRLOWPUDQQOP : TopologyByExample.CompactOpenHomeoGroup (sp7L5R74EVPCIY) :=
  have _h653 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  have _h654 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factPGAKJHNDGK5A Shared00.factSJLJEIMQ2AVQ factS24HNYR35EMW («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factT5AW7TAW7QLD : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic27A7SAUGIGCQ _ _ Shared00.factWWFF5YLF4SGA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factW5WWY4KJ2SI4 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicBTI3WTX5LYSO _ _ factT5AW7TAW7QLD (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factJSRVMWMJMCWY : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factMEAHXZOEB3PN factW5WWY4KJ2SI4 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factTTR4V6N2DBID : ¬(TopologyByExample.HomogeneousSpace (sp7L5R74EVPCIY)) :=
  have _h663 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  have _h664 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicTFPEMK7M3Q2Y _ _ _ factJSRVMWMJMCWY Shared00.factDZ3YHNADYTTM («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factGXSJLL77RTDW : ¬(TopologyByExample.BihomogeneousSpace (sp7L5R74EVPCIY)) :=
  propLogicHSOW4744KAQM _ _ factTTR4V6N2DBID (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7L5R74EVPCIY)))
private theorem factBHY5D46SHZE4 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7L5R74EVPCIY)) :=
  propLogicBTI3WTX5LYSO _ _ factGXSJLL77RTDW (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7L5R74EVPCIY)))
private theorem factP56V2G2SZIXC : ¬(PreconnectedSpace (sp7L5R74EVPCIY)) :=
  have _h672 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  have _h673 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factGGJX2LIQ5MDQ : ¬(DiscreteTopology (sp7L5R74EVPCIY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factX7PIX676BYQG («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factBZEDWFKXWSCZ : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7L5R74EVPCIY)) :=
  propLogicLWJE4IVQAAPA _ _ _ factP56V2G2SZIXC factGGJX2LIQ5MDQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7L5R74EVPCIY)) (h2 := h2))
private theorem factVSADXFMUKIMX : TopologyByExample.FinitelyManyOrbitsSpace (sp7L5R74EVPCIY) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact34K6R5JDGI2U Shared00.fact5LD7LKUB3MHQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZQEMDGIFOX3W : TopologyByExample.OpenOrbitsSpace (sp7L5R74EVPCIY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7G4LY6F377PI factO76NN7LGIBXP («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factW6WYAXDMAEDC : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7L5R74EVPCIY)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factYU3AAZ2E7IHE fact5RLT5SHYEUUC («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factKNGPDLVJ46XZ : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7L5R74EVPCIY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIW7P4XLNJLGF factQ257ODJTRKLD («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factY3HQEX7CREVF : ¬(TopologicalSpace.SeparableSpace (sp7L5R74EVPCIY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factBMUBNN4JSYBM : TopologyByExample.CountableDenseHomogeneousSpace (sp7L5R74EVPCIY) :=
  propLogicCMPIRBUYC3IY _ _ factY3HQEX7CREVF (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7L5R74EVPCIY)) (h1 := h1))
private theorem factA2UICCKG3OFF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7L5R74EVPCIY)) :=
  propLogicHSOW4744KAQM _ _ factGXSJLL77RTDW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7L5R74EVPCIY)))
private theorem factP3LCZQHPNQJW : T1Space (sp7L5R74EVPCIY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWZ3LHVPPEI7E Shared00.factVHQ3Z4DNMRF2 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factIR5FSB32RHCK : T2Space (sp7L5R74EVPCIY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWIIELJ43IZT6 Shared00.fact3RSABESDTSZO («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factW4KVKVBZLBLN : ¬(CompactSpace (sp7L5R74EVPCIY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factIUXRFLB5HSGS : ¬(TopologicalSpace.MetrizableSpace (sp7L5R74EVPCIY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact75JGGIZD5RSJ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factN4MYY7HYUCWJ : ¬(Finite (sp7L5R74EVPCIY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBQPRXUJEFK7W («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact2B27Q25MOWXG : T0Space (sp7L5R74EVPCIY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact63YPOAU5RNYS Shared00.factHG6SFC4PNP6K («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factU6LJ5W4NBRVZ : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factTMBKODIPO373 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factLIPF7ZRUJSGE : ¬(TopologyByExample.RigidSpace (spZ62S2ITJGXXE)) :=
  propLogicJTINVRQPEKBV _ _ _ factU6LJ5W4NBRVZ («conditional_rule.sum-not-rigid-clauses» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factM2GXUWJTVNOM : TopologyByExample.FiniteHomeomorphismGroup (spZ62S2ITJGXXE) :=
  have _h709 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h710 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicFGIVXA4EXIYB _ _ _ _ _ factSDAF2PBZ4M5X Shared00.factTS3VGRYKRB63 factV4W4CFVUWXHM Shared00.factB3BM5OBHFZXW («conditional_rule.sum-nd-finite-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factUNO76TFSLM2K : TopologyByExample.CountableHomeomorphismGroup (spZ62S2ITJGXXE) :=
  have _h713 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h714 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicJGQTOUFGTFC2 _ _ _ _ _ factSDAF2PBZ4M5X Shared00.factO4F3HPVC3DI7 factORW4JCE4BICN Shared00.factB3BM5OBHFZXW («conditional_rule.sum-nd-countable-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factYPQ5LWJB5NS6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZ62S2ITJGXXE)) :=
  propLogicJTINVRQPEKBV _ _ _ factTMBKODIPO373 («conditional_rule.sum-abelian-homeo-reflects» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factUUVZB6CDR464 : TopologyByExample.TorsionHomeomorphismGroup (spZ62S2ITJGXXE) :=
  have _h719 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h720 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicGBWBT2LMWUJE _ _ _ _ _ factSDAF2PBZ4M5X Shared00.factDDGRKHXCHTX2 factUASYWSYX2TAT Shared00.factB3BM5OBHFZXW («conditional_rule.sum-nd-torsion-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factUC2JCTLUEGZO : TopologyByExample.CompactOpenHomeoGroup (spZ62S2ITJGXXE) :=
  have _h723 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h724 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicJGQTOUFGTFC2 _ _ _ _ _ factSDAF2PBZ4M5X Shared00.factEOTKRTHPXSIE factRYZ3RF3L54AU Shared00.factB3BM5OBHFZXW («conditional_rule.sum-nd-compact-open» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factX3CK6KZLPTDD : ¬(TopologyByExample.HomogeneousSpace (spZ62S2ITJGXXE)) :=
  have _h727 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h728 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicYKPW44Q5KJOU _ _ _ _ _ Shared00.factYQBSQFWHFF4H factROMCOKOYY6ZD («conditional_rule.sum-mismatch-not-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factL5G2A2TQFRLH : T0Space (spZ62S2ITJGXXE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6J6AB4EJOSYN fact3UMCGYROPJMU («conditional_rule.sum-t0» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factD4C4PK36C5JO : ¬(T1Space (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factP4GFTUJCGUGC («conditional_rule.sum-t1» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factKVOT4AAI2HHX : ¬(TopologyByExample.BihomogeneousSpace (spZ62S2ITJGXXE)) :=
  propLogicNXLAYIACK4BU _ _ _ factL5G2A2TQFRLH factD4C4PK36C5JO (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spZ62S2ITJGXXE)))
private theorem factYU6LHGDVBBIO : ¬(TopologyByExample.SemiregularSpace (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVYTWD7DD2G2Q («conditional_rule.sum-semiregular» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factA7F2NYKJL4QE : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZ62S2ITJGXXE)) :=
  propLogicMOXRQAPASZVF _ _ _ factD4C4PK36C5JO factYU6LHGDVBBIO (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spZ62S2ITJGXXE)) (h2 := h2))
private theorem factRT63H6BRB26P : ¬(PreconnectedSpace (spZ62S2ITJGXXE)) :=
  have _h742 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h743 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factAS2QAD2C4S4P : ¬(DiscreteTopology (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEP43X7FUS7WX («conditional_rule.sum-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factYQQ77P7G7VUM : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZ62S2ITJGXXE)) :=
  propLogicLWJE4IVQAAPA _ _ _ factRT63H6BRB26P factAS2QAD2C4S4P (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZ62S2ITJGXXE)) (h2 := h2))
private theorem fact6ILZ3VK7BWLF : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spZ62S2ITJGXXE)) :=
  have _h749 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h750 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogic2I2UEC7WLPYO _ _ _ _ factSDAF2PBZ4M5X Shared00.factB3BM5OBHFZXW Shared00.fact4SQXT4WFTJOB («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factTXJZYBS3VPGP : ¬(TopologyByExample.OpenOrbitsSpace (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOBPQDXOOEFL7 («conditional_rule.sum-open-orbits» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factO7WTKPNUVCA3 : TopologyByExample.HomeomorphismFixedPointProperty (spZ62S2ITJGXXE) :=
  have _h755 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  have _h756 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicGY2CZYN4FBJT _ _ _ _ factSDAF2PBZ4M5X Shared00.factZKXEGNCDF6AW Shared00.factB3BM5OBHFZXW («conditional_rule.sum-nd-hfpp-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factNUUN4ILWG3SX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDXAEVN2CUJIK («conditional_rule.sum-strongly-locally-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact7ETSCHVBVZVL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZ62S2ITJGXXE)) :=
  propLogicFKMO4B3AQ6YO _ _ _ _ _ _ _ Shared00.factRZWHITGI7DSG factEAQLNQPGDC4K Shared00.factG53ZYRBW6B3R Shared00.factEP43X7FUS7WX («conditional_rule.sum-countable-cdh-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factXZFAGRROQ63X : ¬(CompletelyRegularSpace (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factANESE6XELUI2 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factLRQUIFNZ66RV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZ62S2ITJGXXE)) :=
  propLogicHSOW4744KAQM _ _ factXZFAGRROQ63X (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spZ62S2ITJGXXE)))
private theorem fact5Z4KX5DLGCU5 : ¬(T2Space (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDTRVG5C5L56X («conditional_rule.sum-t2» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factQONZMS47SAEY : CompactSpace (spZ62S2ITJGXXE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factE6JDVBMRUZZL factMBYX262O5IPR («conditional_rule.sum-compact» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factABGZ6XGY32UU : ¬(TopologicalSpace.MetrizableSpace (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ5MJHZ4BVFKG («conditional_rule.sum-metrizable» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factO5RTEUFR573K : ¬(Finite (spZ62S2ITJGXXE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factCBIGCUGCEZEU («conditional_rule.sum-finite» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem factSZZ2ZWC36GQI : TopologyByExample.RigidSpace (spNB7GRT3EFULB) := inferInstance
private theorem fact2PYGSMXNENID : TopologyByExample.FiniteHomeomorphismGroup (spNB7GRT3EFULB) :=
  propLogicOVQ5B3QYRHE2 _ _ factSZZ2ZWC36GQI (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (spNB7GRT3EFULB)))
private theorem factRZ53HQSSV6L2 : TopologyByExample.CountableHomeomorphismGroup (spNB7GRT3EFULB) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2PYGSMXNENID (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spNB7GRT3EFULB)))
private theorem factYWZZHESWOGQJ : TopologyByExample.AbelianHomeomorphismGroup (spNB7GRT3EFULB) :=
  propLogicOVQ5B3QYRHE2 _ _ factSZZ2ZWC36GQI (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (spNB7GRT3EFULB)))
private theorem factLIBGVDJHEYB7 : TopologyByExample.TorsionHomeomorphismGroup (spNB7GRT3EFULB) :=
  propLogic2ONNXVYZFURY _ _ fact2PYGSMXNENID (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spNB7GRT3EFULB)))
private theorem factAAB56IZ7U777 : TopologyByExample.CompactOpenHomeoGroup (spNB7GRT3EFULB) :=
  propLogicOVQ5B3QYRHE2 _ _ factSZZ2ZWC36GQI (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (spNB7GRT3EFULB)))
private theorem fact77YH3HFUSRQA : ¬(LindelofSpace (spNB7GRT3EFULB)) := TopologyByExample.LargeRigidTree.not_lindelof ((ℝ × Set (Set ℝ)))
private theorem factVRID5FBHSOK6 : ¬(Countable (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ fact77YH3HFUSRQA (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (spNB7GRT3EFULB)))
private theorem factFV47OSLE6SV3 : ¬(TopologyByExample.HomogeneousSpace (spNB7GRT3EFULB)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factRZ53HQSSV6L2 factVRID5FBHSOK6 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (spNB7GRT3EFULB)))
private theorem fact5LNSH2LNVAH5 : ¬(TopologyByExample.BihomogeneousSpace (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factFV47OSLE6SV3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNB7GRT3EFULB)))
private theorem factEVMSQCOGOL42 : T0Space (spNB7GRT3EFULB) :=
  propLogic2ONNXVYZFURY _ _ factSZZ2ZWC36GQI (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (spNB7GRT3EFULB)))
private theorem factYC3YYYPWCCDS : ¬(TopologyByExample.RadialSpace (spNB7GRT3EFULB)) := TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set (Set ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factE6QCBTEE5W5P : ¬(∃ o : LinearOrder (spNB7GRT3EFULB), @OrderTopology (spNB7GRT3EFULB) _ o.toPreorder) := by
  have h795 : (∃ o : LinearOrder (spNB7GRT3EFULB), @OrderTopology (spNB7GRT3EFULB) _ o.toPreorder) → (TopologyByExample.RadialSpace (spNB7GRT3EFULB)) := by
    clear * -
    let X : Type _ := spNB7GRT3EFULB
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (spNB7GRT3EFULB))
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (spNB7GRT3EFULB))
  have h794 : ¬(∃ o : LinearOrder (spNB7GRT3EFULB), @OrderTopology (spNB7GRT3EFULB) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spNB7GRT3EFULB), @OrderTopology (spNB7GRT3EFULB) _ o.toPreorder) (TopologyByExample.RadialSpace (spNB7GRT3EFULB)) factYC3YYYPWCCDS h795
  exact h794
private theorem factUODKJRYUTIRB : ¬(DiscreteTopology (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factE6QCBTEE5W5P (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (spNB7GRT3EFULB)))
private theorem factE6X3CMIOD6QF : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spNB7GRT3EFULB)) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factYWZZHESWOGQJ factEVMSQCOGOL42 factUODKJRYUTIRB (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (spNB7GRT3EFULB)))
private theorem factQCQYMUVTERV5 : ExtremallyDisconnected (spNB7GRT3EFULB) := inferInstance
private theorem fact2M3V7DWQTNWC : ¬(∀ S : Set (Set (spNB7GRT3EFULB)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LargeRigidTree.not_ccc ((ℝ × Set (Set ℝ)))
private theorem factHM7I3MX6XA37 : ¬(PreirreducibleSpace (spNB7GRT3EFULB)) :=
  propLogicBTI3WTX5LYSO _ _ fact2M3V7DWQTNWC (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (spNB7GRT3EFULB)))
private theorem factCPKNMOVCL3IN : ¬(PreconnectedSpace (spNB7GRT3EFULB)) :=
  propLogicNXLAYIACK4BU _ _ _ factQCQYMUVTERV5 factHM7I3MX6XA37 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (spNB7GRT3EFULB)))
private theorem factENQH2VLSYMVP : ¬(TopologyByExample.UniquelyHomogeneousSpace (spNB7GRT3EFULB)) :=
  propLogicLWJE4IVQAAPA _ _ _ factCPKNMOVCL3IN factUODKJRYUTIRB (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spNB7GRT3EFULB)) (h2 := h2))
private theorem factHNCMHFCBQ3TF : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spNB7GRT3EFULB)) :=
  propLogicHXGCY2TARWSJ _ _ _ factRZ53HQSSV6L2 factVRID5FBHSOK6 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (spNB7GRT3EFULB)))
private theorem factOXIIHC4DE56X : PerfectlyNormalSpace (spNB7GRT3EFULB) := inferInstance
private theorem factRFYUE6LWC53E : R0Space (spNB7GRT3EFULB) :=
  propLogic2ONNXVYZFURY _ _ factOXIIHC4DE56X (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (spNB7GRT3EFULB)))
private theorem factWHTTAVYTKHXH : T1Space (spNB7GRT3EFULB) :=
  propLogicVXPYTCAQVOBL _ _ _ factRFYUE6LWC53E factEVMSQCOGOL42 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (spNB7GRT3EFULB)))
private theorem factN2LNU7SFOA2S : ¬(TopologyByExample.OpenOrbitsSpace (spNB7GRT3EFULB)) :=
  propLogicKLNOMKWJHMBL _ _ _ _ fact2PYGSMXNENID factWHTTAVYTKHXH factUODKJRYUTIRB (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (spNB7GRT3EFULB)))
private theorem factUT3NQ5VFF4JP : ¬(¬ IsMeagre (Set.univ : Set (spNB7GRT3EFULB))) := fun h => h (TopologyByExample.LargeRigidTree.meagre (ℝ × Set (Set ℝ)))
private theorem fact7YEPJV7NFTKU : ¬(TopologyByExample.HasIsolatedPoint (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factUT3NQ5VFF4JP (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (spNB7GRT3EFULB)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUJHXSXQH5YNG : Nonempty (spNB7GRT3EFULB) := by
  have h816 : Nonempty (spNB7GRT3EFULB) := inferInstance
  exact h816
private theorem factXAELTNYC6YIB : ¬(Subsingleton (spNB7GRT3EFULB)) :=
  have _h817 : Nonempty (spNB7GRT3EFULB) := conditionUJHXSXQH5YNG
  propLogicBTI3WTX5LYSO _ _ fact7YEPJV7NFTKU (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (spNB7GRT3EFULB)))
private theorem factH7ABT43A4WG7 : TopologyByExample.HomeomorphismFixedPointProperty (spNB7GRT3EFULB) :=
  propLogicZAO4KPUPURWI _ _ _ factSZZ2ZWC36GQI factXAELTNYC6YIB (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (spNB7GRT3EFULB)) (h2 := h2))
private theorem factBHFGXDD5MWVA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spNB7GRT3EFULB)) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factYWZZHESWOGQJ factEVMSQCOGOL42 factUODKJRYUTIRB (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (spNB7GRT3EFULB)))
private theorem factLDB6S7SFTZPA : ¬(TopologicalSpace.SeparableSpace (spNB7GRT3EFULB)) :=
  propLogicBTI3WTX5LYSO _ _ fact2M3V7DWQTNWC (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spNB7GRT3EFULB)))
private theorem factQ7ZXNUQ72VYA : TopologyByExample.CountableDenseHomogeneousSpace (spNB7GRT3EFULB) :=
  propLogicCMPIRBUYC3IY _ _ factLDB6S7SFTZPA (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spNB7GRT3EFULB)) (h1 := h1))
private theorem factSUNP5VWQVCLF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNB7GRT3EFULB)) :=
  propLogicPO62FX7M2V75 _ _ _ factH7ABT43A4WG7 factXAELTNYC6YIB (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (spNB7GRT3EFULB)))
private theorem factQNYB7BVCJAUP : TopologyByExample.SubmetrizableSpace (spNB7GRT3EFULB) := inferInstance
private theorem factJFK5NRDSKPQH : TopologyByExample.FunctionallyHausdorffSpace (spNB7GRT3EFULB) :=
  propLogicOVQ5B3QYRHE2 _ _ factQNYB7BVCJAUP (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (spNB7GRT3EFULB)))
private theorem fact6RABNMGWGFIF : T25Space (spNB7GRT3EFULB) :=
  propLogic2ONNXVYZFURY _ _ factJFK5NRDSKPQH (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (spNB7GRT3EFULB)))
private theorem factHLJ43B2UFLFS : T2Space (spNB7GRT3EFULB) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6RABNMGWGFIF (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (spNB7GRT3EFULB)))
private theorem factZDWEWB4R5AO4 : ¬(SigmaCompactSpace (spNB7GRT3EFULB)) :=
  propLogicBTI3WTX5LYSO _ _ fact77YH3HFUSRQA (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (spNB7GRT3EFULB)))
private theorem factEBV35SOXWR4E : ¬(CompactSpace (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factZDWEWB4R5AO4 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (spNB7GRT3EFULB)))
private theorem factQ6GCDWQH6YD5 : ¬(FrechetUrysohnSpace (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factYC3YYYPWCCDS (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spNB7GRT3EFULB)))
private theorem fact22YXBFLYM3KK : ¬(FirstCountableTopology (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factQ6GCDWQH6YD5 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spNB7GRT3EFULB)))
private theorem factKGR4FYOL2T6D : ¬(TopologicalSpace.MetrizableSpace (spNB7GRT3EFULB)) :=
  propLogicBTI3WTX5LYSO _ _ fact22YXBFLYM3KK (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (spNB7GRT3EFULB)))
private theorem factZPTMELAVJD27 : ¬(SecondCountableTopology (spNB7GRT3EFULB)) :=
  propLogicBTI3WTX5LYSO _ _ fact77YH3HFUSRQA (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (spNB7GRT3EFULB)))
private theorem factQLLWWSOACWZG : ¬(Finite (spNB7GRT3EFULB)) :=
  propLogicHSOW4744KAQM _ _ factZPTMELAVJD27 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spNB7GRT3EFULB)))
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨factNLIFIDWRP3L3, Shared00.factMKX3DZJZH2HN, Shared00.factD2NF3WVVOWSP, Shared00.factPEBLRJH7LR34, Shared00.factMNYSKP6CXG5B, Shared00.factKP2LYYOEKYBM, factNZKNQDS5CGEB, factBKKQUDO44Y4I, factV2ZS5NZT63XT, factBNEENAAOUAMF, Shared00.factRWKLUTZMIGRK, Shared00.factNN73FJAYM26H, Shared00.factCTO5XLHYKVY6, Shared00.factYDUAXTKKHYNL, factWCPGSTKRZGPG, factEBFZDEN37KHR, Shared00.factKYXBGPYB3NBG, Shared00.factGYVFI67YXR6J, Shared00.fact3AKF6VV4SQW2, factKHWG3OY4FE6X, Shared00.factUK5OJ2ZUWPLS, Shared00.factCRTZ4OLCFWPG, Shared00.factPPA7Q463OKXJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false factNLIFIDWRP3L3) (dec_false Shared00.factMKX3DZJZH2HN) (dec_false Shared00.factD2NF3WVVOWSP) (dec_false Shared00.factPEBLRJH7LR34) (dec_false Shared00.factMNYSKP6CXG5B) (dec_false Shared00.factKP2LYYOEKYBM) (dec_false factNZKNQDS5CGEB) (dec_false factBKKQUDO44Y4I) (dec_false factV2ZS5NZT63XT) (dec_false factBNEENAAOUAMF) (dec_true Shared00.factRWKLUTZMIGRK) (dec_false Shared00.factNN73FJAYM26H) (dec_true Shared00.factCTO5XLHYKVY6) (dec_false Shared00.factYDUAXTKKHYNL) (dec_false factWCPGSTKRZGPG) (dec_false factEBFZDEN37KHR) (dec_false Shared00.factKYXBGPYB3NBG) (dec_false Shared00.factGYVFI67YXR6J) (dec_true Shared00.fact3AKF6VV4SQW2) (dec_true factKHWG3OY4FE6X) (dec_false Shared00.factUK5OJ2ZUWPLS) (dec_false Shared00.factCRTZ4OLCFWPG) (dec_false Shared00.factPPA7Q463OKXJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, Shared00.factENNFTIYRK4HG, realises1⟩
-- 00000100001111101100100: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (T1Space (ℝ ⊕ Unit)) ∧ (T2Space (ℝ ⊕ Unit)) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit)) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(Finite (ℝ ⊕ Unit))) := ⟨factOJ2A6VYGELRQ, fact56GGCFABID5C, fact6OZ3WTSMZIGH, factXLLBYS5MFQMK, factZWE7O3GXEBS7, factKTRN64VYEQCK, factRGRRXICV6CBI, factKNP7X77PS4AT, factE33BHTLPWHDT, factZE2AL7KJUAKU, factYKI22SNYFJ36, factRME72WFARR3M, factFWYBKV4EHX2C, factJDSRFTM55YHQ, factRDTUKPMMWG2A, factXPHQUCLEEUC2, fact7DBIP4Q6K5A2, factGXSJK3DMPOH4, factPGNZBXHWEOP6, factDBY6PRG5QFYJ, factI6C4EFT4VV7J, factB2KP4QDS4MQD, fact5JAO6PILYTOW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  Core.mk_realises 1276960 (dec_false factOJ2A6VYGELRQ) (dec_false fact56GGCFABID5C) (dec_false fact6OZ3WTSMZIGH) (dec_false factXLLBYS5MFQMK) (dec_false factZWE7O3GXEBS7) (dec_true factKTRN64VYEQCK) (dec_false factRGRRXICV6CBI) (dec_false factKNP7X77PS4AT) (dec_false factE33BHTLPWHDT) (dec_false factZE2AL7KJUAKU) (dec_true factYKI22SNYFJ36) (dec_true factRME72WFARR3M) (dec_true factFWYBKV4EHX2C) (dec_true factJDSRFTM55YHQ) (dec_true factRDTUKPMMWG2A) (dec_false factXPHQUCLEEUC2) (dec_true fact7DBIP4Q6K5A2) (dec_true factGXSJK3DMPOH4) (dec_false factPGNZBXHWEOP6) (dec_false factDBY6PRG5QFYJ) (dec_true factI6C4EFT4VV7J) (dec_false factB2KP4QDS4MQD) (dec_false fact5JAO6PILYTOW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, factOV7LYUMK43HV, realises19⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨factUKA7ZSVDYNBU, Shared00.fact2DZNHHLSYH3Y, Shared00.factHYKIANKDYLYO, Shared00.factHGLFX3G4MJWL, Shared00.factNJUNQZ2YFFGK, Shared00.factYGHIXWDPNMXY, fact5SYBIEJPXV33, factTBYIF3M7OC3H, Shared00.factKR2NKW7RD37T, factK5V5LXORLJYG, Shared00.factL2OVGAPPLGFR, Shared00.fact5X55OSTYJJVY, Shared00.factXYBZ3O7LXMQV, Shared00.factX7CGU5TM5ABT, factFUYJH5MXWJOE, factGMPN6MHKOALQ, Shared00.factIXL26KKHI4A5, Shared00.fact5OHSU2SD464C, Shared00.factZYAIY5AKYIML, Shared00.factNHK25I5ZVUSG, Shared00.factMSTLCRRLGM5K, Shared00.factIVJ4QCQ6ARWV, Shared00.factWURFYKNVL554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false factUKA7ZSVDYNBU) (dec_true Shared00.fact2DZNHHLSYH3Y) (dec_true Shared00.factHYKIANKDYLYO) (dec_true Shared00.factHGLFX3G4MJWL) (dec_true Shared00.factNJUNQZ2YFFGK) (dec_true Shared00.factYGHIXWDPNMXY) (dec_false fact5SYBIEJPXV33) (dec_false factTBYIF3M7OC3H) (dec_false Shared00.factKR2NKW7RD37T) (dec_false factK5V5LXORLJYG) (dec_true Shared00.factL2OVGAPPLGFR) (dec_false Shared00.fact5X55OSTYJJVY) (dec_false Shared00.factXYBZ3O7LXMQV) (dec_false Shared00.factX7CGU5TM5ABT) (dec_false factFUYJH5MXWJOE) (dec_false factGMPN6MHKOALQ) (dec_false Shared00.factIXL26KKHI4A5) (dec_false Shared00.fact5OHSU2SD464C) (dec_true Shared00.factZYAIY5AKYIML) (dec_true Shared00.factNHK25I5ZVUSG) (dec_false Shared00.factMSTLCRRLGM5K) (dec_false Shared00.factIVJ4QCQ6ARWV) (dec_true Shared00.factWURFYKNVL554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared00.factXHRH4IJ4M6QZ, realises45⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨factYARDVZCVQUHW, factNW4X3VTRBHNH, factA7JE7IHOBE5R, factWAYH2VUL7DBE, fact7EYCG7R23RSA, factABKPCDKXFY5O, factVGMTT4VKAAPM, factB3XM65KJBPBT, fact2TXSVZJZ4NG7, factX7XNOWBZVO3T, factVX57ODP32XHF, factUL5EDFFVL2ZU, factDBAZM7K4SBY7, factCNGP723TSY47, factJFSCS2VUIAIU, fact2V7QNMXKF34C, factCOZCO7SGP2OE, factBH3OGVCHOBOM, factV7GMMHUIXB5G, fact3R4EU2USJW3A, factTDNDN6HNWWQW, factS7ZWTSEQLDTC, factABH6GLKI24U5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false factYARDVZCVQUHW) (dec_false factNW4X3VTRBHNH) (dec_false factA7JE7IHOBE5R) (dec_false factWAYH2VUL7DBE) (dec_false fact7EYCG7R23RSA) (dec_false factABKPCDKXFY5O) (dec_false factVGMTT4VKAAPM) (dec_false factB3XM65KJBPBT) (dec_false fact2TXSVZJZ4NG7) (dec_false factX7XNOWBZVO3T) (dec_true factVX57ODP32XHF) (dec_false factUL5EDFFVL2ZU) (dec_true factDBAZM7K4SBY7) (dec_false factCNGP723TSY47) (dec_false factJFSCS2VUIAIU) (dec_false fact2V7QNMXKF34C) (dec_true factCOZCO7SGP2OE) (dec_true factBH3OGVCHOBOM) (dec_false factV7GMMHUIXB5G) (dec_false fact3R4EU2USJW3A) (dec_true factTDNDN6HNWWQW) (dec_false factS7ZWTSEQLDTC) (dec_false factABH6GLKI24U5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, factJLUPBNQC4ZY3, realises59⟩
-- 01101100001000000010001: sum(four-point-crown, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) := ⟨fact2ARA5NL4G2IM, factQ3V6ZNWHYUO5, factBCWMT3KN5V4H, factYV3LLRT63O2D, fact5MLJRVJO52OJ, fact75I57LZYRABZ, factYXP5YI2UKT3Q, factG5JOY62SMVNL, factWOHSM52RAAHT, factRTUWT6TCW3RD, fact2UKKGO4OJB7U, factZSR7GCUGRB6H, factAGJ6ORQWCWTB, factZN7XNJU537HD, factJFKPCECLGYMN, factLS2S7H4ULLM4, factH2GSM7V3J637, fact4AW2VHLJXECI, fact2LVFY2IIJETT, factWWIFOAC5SCID, factWBB4X4F6OCHI, fact5FTNA633RIIO, factCLUF4UKRXEOE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  Core.mk_realises 4457526 (dec_false fact2ARA5NL4G2IM) (dec_true factQ3V6ZNWHYUO5) (dec_true factBCWMT3KN5V4H) (dec_false factYV3LLRT63O2D) (dec_true fact5MLJRVJO52OJ) (dec_true fact75I57LZYRABZ) (dec_false factYXP5YI2UKT3Q) (dec_false factG5JOY62SMVNL) (dec_false factWOHSM52RAAHT) (dec_false factRTUWT6TCW3RD) (dec_true fact2UKKGO4OJB7U) (dec_false factZSR7GCUGRB6H) (dec_false factAGJ6ORQWCWTB) (dec_false factZN7XNJU537HD) (dec_false factJFKPCECLGYMN) (dec_false factLS2S7H4ULLM4) (dec_false factH2GSM7V3J637) (dec_false fact4AW2VHLJXECI) (dec_true fact2LVFY2IIJETT) (dec_false factWWIFOAC5SCID) (dec_false factWBB4X4F6OCHI) (dec_false fact5FTNA633RIIO) (dec_true factCLUF4UKRXEOE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, factVCGZMBKLXTP4, realises64⟩
-- 00000000001010000000000: sum(discrete-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨factWVQUVMT47337, factO7IG6HT3G27Q, factL5VNAXCLCIAP, factRUDKKHA2JPTL, factNKB4QAXN5FOS, factAKVMM5MNAB7D, factABDCEEVXMFX4, factDPFKN72QKLXK, factJ2C36F2OQ47U, factN3UPGIWSOKXD, factUQ52SWAZ2VJR, factIPQZTWA5HQYF, factEH6PZYL7AF3L, factXAOXPTDCN4UY, factXFTWFXSQHF7Q, factZ5YC24VBOABX, factYLJSJVCUWS7A, factGFA2NA6Z3W2W, factY2CMENPAPA3C, fact6XWN2PYFE3KW, fact3VARRA6ZSTAT, factRK2KIGITSZVP, factXLNYVLYKIC7T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (5120 : Nat).testBit i.val) :=
  Core.mk_realises 5120 (dec_false factWVQUVMT47337) (dec_false factO7IG6HT3G27Q) (dec_false factL5VNAXCLCIAP) (dec_false factRUDKKHA2JPTL) (dec_false factNKB4QAXN5FOS) (dec_false factAKVMM5MNAB7D) (dec_false factABDCEEVXMFX4) (dec_false factDPFKN72QKLXK) (dec_false factJ2C36F2OQ47U) (dec_false factN3UPGIWSOKXD) (dec_true factUQ52SWAZ2VJR) (dec_false factIPQZTWA5HQYF) (dec_true factEH6PZYL7AF3L) (dec_false factXAOXPTDCN4UY) (dec_false factXFTWFXSQHF7Q) (dec_false factZ5YC24VBOABX) (dec_false factYLJSJVCUWS7A) (dec_false factGFA2NA6Z3W2W) (dec_false factY2CMENPAPA3C) (dec_false fact6XWN2PYFE3KW) (dec_false fact3VARRA6ZSTAT) (dec_false factRK2KIGITSZVP) (dec_false factXLNYVLYKIC7T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5120 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, factKD3ECQGBXM5K, realises99⟩
-- 00000000001010100000000: sum(discrete-ordinal-limit-successors, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨factZNASGP7ZC3W7, factKGF3JUM4CC5W, factEHWEIMM37O5P, factHQRXEOLU7Q46, factOGEVI4J7EU2L, factMJTJPRGCESN4, factCH5PUFHWN7JY, fact62HGHTRV3ZM5, factM4MFFAWP4LQN, factNVKQTUY3VDFK, factZZKKFYNI554D, factPNBCTBFFJGVN, factC7EJABSMB2QM, factZTH47W7MBTQM, factZNODWR532YCE, factT776F7T4CJVW, fact3D7K5LZVH6SL, factVFUVEZHG3XBB, fact32IFUG7KW6TX, fact2FKU6B5CTF6S, factZI7JATOHAERU, factAOMYBXZZNL6T, factLK6W3HXFOXI5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (21504 : Nat).testBit i.val) :=
  Core.mk_realises 21504 (dec_false factZNASGP7ZC3W7) (dec_false factKGF3JUM4CC5W) (dec_false factEHWEIMM37O5P) (dec_false factHQRXEOLU7Q46) (dec_false factOGEVI4J7EU2L) (dec_false factMJTJPRGCESN4) (dec_false factCH5PUFHWN7JY) (dec_false fact62HGHTRV3ZM5) (dec_false factM4MFFAWP4LQN) (dec_false factNVKQTUY3VDFK) (dec_true factZZKKFYNI554D) (dec_false factPNBCTBFFJGVN) (dec_true factC7EJABSMB2QM) (dec_false factZTH47W7MBTQM) (dec_true factZNODWR532YCE) (dec_false factT776F7T4CJVW) (dec_false fact3D7K5LZVH6SL) (dec_false factVFUVEZHG3XBB) (dec_false fact32IFUG7KW6TX) (dec_false fact2FKU6B5CTF6S) (dec_false factZI7JATOHAERU) (dec_false factAOMYBXZZNL6T) (dec_false factLK6W3HXFOXI5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, factP57ON7A73QCI, realises103⟩
-- 00000011001101111100000: product(discrete-ordinal-limit-successors, real-direct-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) := ⟨factKX3SNWMGX4PO, factUA3WZ2VVVBEW, factIX7J5GWDKIF3, factAJ2UW45GIXJF, fact2SBEIIRYPJC5, fact6OUEJG7WPBB5, factWZQXJ3C36XYS, factC7I5KPK7T6WE, fact6ONC65NT23JV, factMTGEWKQEPDXB, factSHMFUCX5BTC7, factDDL3BJKRF26J, factDG3UD6XKX37N, factDLLE2V4VMGAE, factUILM6CZG6DQL, fact3NWF7KDP4Z7N, factGWWAB6KCYSO5, factV3GFWXCFABPP, fact2KGTJFDPLAG3, fact4E2ZSUTDJL55, factUGBIQ2ZZTXUH, factTGHOOGXJ6Z37, fact3QNC7MVZZ6MK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)) = (fun i ↦ (257216 : Nat).testBit i.val) :=
  Core.mk_realises 257216 (dec_false factKX3SNWMGX4PO) (dec_false factUA3WZ2VVVBEW) (dec_false factIX7J5GWDKIF3) (dec_false factAJ2UW45GIXJF) (dec_false fact2SBEIIRYPJC5) (dec_false fact6OUEJG7WPBB5) (dec_true factWZQXJ3C36XYS) (dec_true factC7I5KPK7T6WE) (dec_false fact6ONC65NT23JV) (dec_false factMTGEWKQEPDXB) (dec_true factSHMFUCX5BTC7) (dec_true factDDL3BJKRF26J) (dec_false factDG3UD6XKX37N) (dec_true factDLLE2V4VMGAE) (dec_true factUILM6CZG6DQL) (dec_true fact3NWF7KDP4Z7N) (dec_true factGWWAB6KCYSO5) (dec_true factV3GFWXCFABPP) (dec_false fact2KGTJFDPLAG3) (dec_false fact4E2ZSUTDJL55) (dec_false factUGBIQ2ZZTXUH) (dec_false factTGHOOGXJ6Z37) (dec_false fact3QNC7MVZZ6MK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)), inferInstance, factJPCTM66NW4ZP, realises120⟩
-- 00000100000010100000000: sum(discrete-ordinal-limit-successors, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) := ⟨factL7I32XJFOZHF, factOKS2ED73MJIB, factUXHLDNOAOZCN, factHXSF5CEUM6PA, factNRAFOR66XGQV, factL25ISQZIFGBX, fact2PZOK6Y3EUKT, factTKMOBWAOEHYH, factQFLOROCXSTCM, factTNPRZQD6OGFN, factGYSZEEIHRZMX, factHZACLA3HSSRL, factCYBC5K4ZYLWX, fact6FT6AE5OLH5O, factEERY2J4NO2DV, factFC6SB7VEMYV2, fact75A72F7Y6VGC, factYKBSCNOAOG3C, factQQIBBD3M6WEN, fact5W5IMV75MPLT, factEUC4UYPW7WIL, factEOJSB2YAM7SV, factK6E3ZO6MDOKY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (20512 : Nat).testBit i.val) :=
  Core.mk_realises 20512 (dec_false factL7I32XJFOZHF) (dec_false factOKS2ED73MJIB) (dec_false factUXHLDNOAOZCN) (dec_false factHXSF5CEUM6PA) (dec_false factNRAFOR66XGQV) (dec_true factL25ISQZIFGBX) (dec_false fact2PZOK6Y3EUKT) (dec_false factTKMOBWAOEHYH) (dec_false factQFLOROCXSTCM) (dec_false factTNPRZQD6OGFN) (dec_false factGYSZEEIHRZMX) (dec_false factHZACLA3HSSRL) (dec_true factCYBC5K4ZYLWX) (dec_false fact6FT6AE5OLH5O) (dec_true factEERY2J4NO2DV) (dec_false factFC6SB7VEMYV2) (dec_false fact75A72F7Y6VGC) (dec_false factYKBSCNOAOG3C) (dec_false factQQIBBD3M6WEN) (dec_false fact5W5IMV75MPLT) (dec_false factEUC4UYPW7WIL) (dec_false factEOJSB2YAM7SV) (dec_false factK6E3ZO6MDOKY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)), inferInstance, factDQTUSFCDWK6O, realises130⟩
-- 00000100001000100000000: sum(four-point-crown, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact74V7SIJCRSNW, factDPELHIJTDQLT, factRFW6Z72N4TNT, fact3TXWCFY6VRYU, factWET3ELQWICLP, factV5MENIYEEOVJ, factA72BSVDM33GO, factFZYR3BVZAXGZ, factZSODWUMPGECV, factRLRAHL5J3Z5K, factGCPE2M6XTQWK, factW7NO4MKGG32M, factRHHPPXBRVGIH, factEB7YUAMUIOF6, factCO5VKRRL55U3, factBJD53X6WSTDE, factD7XKLQFT2VZY, factHKSS6F77G44R, factG7KCQ4TSEZFC, factASQOU5NBNTOE, factPOU64PZZOM53, factV37PK4FQESTZ, factJS3TB4RVMVXO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (17440 : Nat).testBit i.val) :=
  Core.mk_realises 17440 (dec_false fact74V7SIJCRSNW) (dec_false factDPELHIJTDQLT) (dec_false factRFW6Z72N4TNT) (dec_false fact3TXWCFY6VRYU) (dec_false factWET3ELQWICLP) (dec_true factV5MENIYEEOVJ) (dec_false factA72BSVDM33GO) (dec_false factFZYR3BVZAXGZ) (dec_false factZSODWUMPGECV) (dec_false factRLRAHL5J3Z5K) (dec_true factGCPE2M6XTQWK) (dec_false factW7NO4MKGG32M) (dec_false factRHHPPXBRVGIH) (dec_false factEB7YUAMUIOF6) (dec_true factCO5VKRRL55U3) (dec_false factBJD53X6WSTDE) (dec_false factD7XKLQFT2VZY) (dec_false factHKSS6F77G44R) (dec_false factG7KCQ4TSEZFC) (dec_false factASQOU5NBNTOE) (dec_false factPOU64PZZOM53) (dec_false factV37PK4FQESTZ) (dec_false factJS3TB4RVMVXO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, factAXOJMWPL4NLB, realises139⟩
-- 00000100001101101100000: sum(cantor-cube-continuum, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨factTEZJKMREH6CU, factCZJCYZ4YCR34, factLOFO74MECAMD, fact2IDUZGBPW5FC, fact7LK57MXEAVPT, factWRLOWPUDQQOP, factTTR4V6N2DBID, factGXSJLL77RTDW, factBHY5D46SHZE4, factBZEDWFKXWSCZ, factVSADXFMUKIMX, factZQEMDGIFOX3W, factW6WYAXDMAEDC, factKNGPDLVJ46XZ, factBMUBNN4JSYBM, factA2UICCKG3OFF, factP3LCZQHPNQJW, factIR5FSB32RHCK, factW4KVKVBZLBLN, factP56V2G2SZIXC, factIUXRFLB5HSGS, factGGJX2LIQ5MDQ, factN4MYY7HYUCWJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (224288 : Nat).testBit i.val) :=
  Core.mk_realises 224288 (dec_false factTEZJKMREH6CU) (dec_false factCZJCYZ4YCR34) (dec_false factLOFO74MECAMD) (dec_false fact2IDUZGBPW5FC) (dec_false fact7LK57MXEAVPT) (dec_true factWRLOWPUDQQOP) (dec_false factTTR4V6N2DBID) (dec_false factGXSJLL77RTDW) (dec_false factBHY5D46SHZE4) (dec_false factBZEDWFKXWSCZ) (dec_true factVSADXFMUKIMX) (dec_true factZQEMDGIFOX3W) (dec_false factW6WYAXDMAEDC) (dec_true factKNGPDLVJ46XZ) (dec_true factBMUBNN4JSYBM) (dec_false factA2UICCKG3OFF) (dec_true factP3LCZQHPNQJW) (dec_true factIR5FSB32RHCK) (dec_false factW4KVKVBZLBLN) (dec_false factP56V2G2SZIXC) (dec_false factIUXRFLB5HSGS) (dec_false factGGJX2LIQ5MDQ) (dec_false factN4MYY7HYUCWJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact2B27Q25MOWXG, realises159⟩
-- 01101100000010000010000: sum(right-order-naturals, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(TopologyByExample.RigidSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(Finite ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) := ⟨factLIPF7ZRUJSGE, factM2GXUWJTVNOM, factUNO76TFSLM2K, factYPQ5LWJB5NS6, factUUVZB6CDR464, factUC2JCTLUEGZO, factX3CK6KZLPTDD, factKVOT4AAI2HHX, factA7F2NYKJL4QE, factYQQ77P7G7VUM, fact6ILZ3VK7BWLF, factTXJZYBS3VPGP, factO7WTKPNUVCA3, factNUUN4ILWG3SX, fact7ETSCHVBVZVL, factLRQUIFNZ66RV, factD4C4PK36C5JO, fact5Z4KX5DLGCU5, factQONZMS47SAEY, factRT63H6BRB26P, factABGZ6XGY32UU, factAS2QAD2C4S4P, factO5RTEUFR573K⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (266294 : Nat).testBit i.val) :=
  Core.mk_realises 266294 (dec_false factLIPF7ZRUJSGE) (dec_true factM2GXUWJTVNOM) (dec_true factUNO76TFSLM2K) (dec_false factYPQ5LWJB5NS6) (dec_true factUUVZB6CDR464) (dec_true factUC2JCTLUEGZO) (dec_false factX3CK6KZLPTDD) (dec_false factKVOT4AAI2HHX) (dec_false factA7F2NYKJL4QE) (dec_false factYQQ77P7G7VUM) (dec_false fact6ILZ3VK7BWLF) (dec_false factTXJZYBS3VPGP) (dec_true factO7WTKPNUVCA3) (dec_false factNUUN4ILWG3SX) (dec_false fact7ETSCHVBVZVL) (dec_false factLRQUIFNZ66RV) (dec_false factD4C4PK36C5JO) (dec_false fact5Z4KX5DLGCU5) (dec_true factQONZMS47SAEY) (dec_false factRT63H6BRB26P) (dec_false factABGZ6XGY32UU) (dec_false factAS2QAD2C4S4P) (dec_false factO5RTEUFR573K)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266294 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, factL5G2A2TQFRLH, realises177⟩
-- 11111100000010101100000: large-rigid-tree-2-to-2-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (T1Space (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (T2Space (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(PreconnectedSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(DiscreteTopology (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) ∧ (¬(Finite (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) := ⟨factSZZ2ZWC36GQI, fact2PYGSMXNENID, factRZ53HQSSV6L2, factYWZZHESWOGQJ, factLIBGVDJHEYB7, factAAB56IZ7U777, factFV47OSLE6SV3, fact5LNSH2LNVAH5, factE6X3CMIOD6QF, factENQH2VLSYMVP, factHNCMHFCBQ3TF, factN2LNU7SFOA2S, factH7ABT43A4WG7, factBHFGXDD5MWVA, factQ7ZXNUQ72VYA, factSUNP5VWQVCLF, factWHTTAVYTKHXH, factHLJ43B2UFLFS, factEBV35SOXWR4E, factCPKNMOVCL3IN, factKGR4FYOL2T6D, factUODKJRYUTIRB, factQLLWWSOACWZG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) = (fun i ↦ (217151 : Nat).testBit i.val) :=
  Core.mk_realises 217151 (dec_true factSZZ2ZWC36GQI) (dec_true fact2PYGSMXNENID) (dec_true factRZ53HQSSV6L2) (dec_true factYWZZHESWOGQJ) (dec_true factLIBGVDJHEYB7) (dec_true factAAB56IZ7U777) (dec_false factFV47OSLE6SV3) (dec_false fact5LNSH2LNVAH5) (dec_false factE6X3CMIOD6QF) (dec_false factENQH2VLSYMVP) (dec_false factHNCMHFCBQ3TF) (dec_false factN2LNU7SFOA2S) (dec_true factH7ABT43A4WG7) (dec_false factBHFGXDD5MWVA) (dec_true factQ7ZXNUQ72VYA) (dec_false factSUNP5VWQVCLF) (dec_true factWHTTAVYTKHXH) (dec_true factHLJ43B2UFLFS) (dec_false factEBV35SOXWR4E) (dec_false factCPKNMOVCL3IN) (dec_false factKGR4FYOL2T6D) (dec_false factUODKJRYUTIRB) (dec_false factQLLWWSOACWZG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217151 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))), inferInstance, factEVMSQCOGOL42, realises208⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
