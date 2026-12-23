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
import TopologyByExample.ForbiddenTriples.GamesExamples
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
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.HalfOpenInterval
import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.LexicographicHomogeneous
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PuncturedRigidSquareSum
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWRP2Antipodal
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableCompactnessLEquivalence
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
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
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.MediumCluster10MainClosures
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
import TopologyByExample.Theorems.OrderMore
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev spHPDXZJO23MZM := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
private noncomputable abbrev sp7EZATGIPZMKM := (TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))
private noncomputable abbrev spZLG26UGMCF4X := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp7F3EWR7Y6AH2 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev spCT4IZYRQCBME := (Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)
private noncomputable abbrev spUTZY5OSJGWIB := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private noncomputable abbrev spU5FG5WBGPB6T := ℕ → (TopologyByExample.CantorCubeTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h2 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h4 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h4
private theorem fact3LBUU4SROAPM : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h3 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h5 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factATWLAYESSI2X («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factZCSZAQ6KQDPL : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h8 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h9 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factJ7WMMMIXKBTX («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factRY5CHAJOP5EN : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h12 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h13 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factAXCXCPEBVPCI («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factIDWX5NLFM5CE : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h16 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h17 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factWNBW3A5WVTE6 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factNOFOC46UKTIJ : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h21 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factCMVWD6EIVUY3 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact2N5YBKTSWABH : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicQFMCZQKWRTHQ _ _ _ _ Shared01.factUZHZXO3WGRBC Shared01.factFHN3CDRPTJZK Shared01.factRYYGFH6UI65A (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factIMOC2TQFDU2U : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ Shared01.factEHLQ5IEGR2SD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factF4YBSW3FUFQU : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factIMOC2TQFDU2U (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factSZF522CDK3OZ : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factEHLQ5IEGR2SD (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factKSO3GTPWI5GR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ factIMOC2TQFDU2U (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact2UYMN22H6UAM : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h34 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicAHLBXSEGHYIE _ _ Shared01.factYQUULD2MIZOO («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factPCZAYHCPQVZ7 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h37 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h38 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogic7WTFSRG6QWBW _ _ _ Shared01.factZVOFDFZEMOSB («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factJZTWBWQGSHLJ : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem factJJDDGIYBJJG7 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem factMSWEGO4TOT2V : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factJJDDGIYBJJG7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem factM2GSOPWAEMJM : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem factLTRCYO53QCVZ : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogicLWJE4IVQAAPA _ _ _ factR65YE3TFKFCS Shared01.factM6MNJHGZ2VKI (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact7SDTHFRF2TO2 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factKALV3EJUHS6L (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem factVDT2UMRDJT5N : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factKALV3EJUHS6L (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
private theorem fact4QBIXPC4FX2K : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem factQSNGKKBWCVVZ : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogicOVQ5B3QYRHE2 _ _ fact4QBIXPC4FX2K (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem factZXPK3ODLJRV2 : Subsingleton Empty := inferInstance
private theorem factGOPAUDBGJTH6 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact3SBOG24ZZMUX : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogicOVQ5B3QYRHE2 _ _ fact4QBIXPC4FX2K (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem factZDO7IUNLLZKW : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic2ONNXVYZFURY _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem factQOONG32P3YPU : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogicOVQ5B3QYRHE2 _ _ fact4QBIXPC4FX2K (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact5Y2P4WCE7JEC : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact5EIQ76JSYJBX : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem factQ2VJYZJF5JCO : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem factAAAREEI5ATAS : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem factMB67KKQO5VKI : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ fact5Y2P4WCE7JEC (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem factN2AHS4JC6X5O : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic2ONNXVYZFURY _ _ fact5Y2P4WCE7JEC (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem factOIJLIO5VY4YO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem factTMYSG2Z5V5AO : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic7P4VMALEVM6E _ _ _ factZXPK3ODLJRV2 factOIJLIO5VY4YO (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem factGRK24VWLJMRH : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem factK6OMSBUQEZPY : DiscreteTopology Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem factE2R7GAD6V63K : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factK6OMSBUQEZPY (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem factLBZSSLFZFEEO : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem factBUDPSC5TLGS2 : T2Space Empty :=
  propLogic2ONNXVYZFURY _ _ factLBZSSLFZFEEO (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact7ZW3ITJ7HNQQ : T1Space Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factBUDPSC5TLGS2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem factMFA5B72KH4CY : Finite Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem factMPG5YROZ3UGD : CompactSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factMFA5B72KH4CY (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact7KR5ETIWFP2Z : TopologyByExample.BiconnectedSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact446MT3KNFPDZ : PreconnectedSpace Empty :=
  propLogic2ONNXVYZFURY _ _ fact7KR5ETIWFP2Z (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem factYN235X3CUN62 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem factJETUFRBOONTD : TopologicalSpace.MetrizableSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factYN235X3CUN62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Empty)))
private theorem factNBS4HH4MGIOT : T0Space Empty :=
  propLogic2ONNXVYZFURY _ _ fact4QBIXPC4FX2K (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact5MB33S6KODGN : ¬(TopologyByExample.RigidSpace (spUTZY5OSJGWIB)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factTUKZYJNUI74U : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUTZY5OSJGWIB)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factJNZQUIQNP5H4 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factYW4UW4YOMRKE : ¬(TopologyByExample.CountableHomeomorphismGroup (spUTZY5OSJGWIB)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factQD4XOBC7PB3Y («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factY6EA2PSKIETA : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUTZY5OSJGWIB)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factCUE3PJ65QAKL («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factYOAZWCFAQ7UT : ¬(TopologyByExample.TorsionHomeomorphismGroup (spUTZY5OSJGWIB)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factNB64YOUWEL55 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63QZDCAEQGTF : Nontrivial TopologyByExample.RigidDendrite := by
  have h105 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h107 : Nonempty (ℕ → Bool) := inferInstance
  exact h107
private theorem factRW2UV3PQK3SH : TopologyByExample.CompactOpenHomeoGroup (spUTZY5OSJGWIB) :=
  have _h106 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h108 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factY4JKAKQJQ4AV Shared01.factYZHUYVP3R4CV factJZTWBWQGSHLJ («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factOWAE7ZZBVS5T : ¬(TopologyByExample.HomogeneousSpace (spUTZY5OSJGWIB)) :=
  have _h111 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h112 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factY4JKAKQJQ4AV («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factUPM4GZR75H7M : ¬(TopologyByExample.BihomogeneousSpace (spUTZY5OSJGWIB)) :=
  propLogicHSOW4744KAQM _ _ factOWAE7ZZBVS5T (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spUTZY5OSJGWIB)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h118 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h118
private theorem factFHVVKOTVDWIH : ¬(PreconnectedSpace (spUTZY5OSJGWIB)) :=
  have _h119 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h120 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factKFLPAOMK5VZB : ¬(TotallySeparatedSpace (spUTZY5OSJGWIB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factINZG24KTG2RM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUTZY5OSJGWIB)) :=
  propLogicYFONIEFLNX4A _ _ _ factFHVVKOTVDWIH factKFLPAOMK5VZB (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spUTZY5OSJGWIB)) (h2 := h2))
private theorem factDQXGUGIENYG5 : ¬(DiscreteTopology (spUTZY5OSJGWIB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factYOAKVSAYU2VF : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUTZY5OSJGWIB)) :=
  propLogicLWJE4IVQAAPA _ _ _ factFHVVKOTVDWIH factDQXGUGIENYG5 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spUTZY5OSJGWIB)) (h2 := h2))
private theorem fact2QT4SDODW7BO : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spUTZY5OSJGWIB)) :=
  have _h130 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h131 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factY4JKAKQJQ4AV Shared01.factHP2HSHM6QWXE («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factU3SH6WGBIESO : ¬(TopologyByExample.OpenOrbitsSpace (spUTZY5OSJGWIB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factV4VZ5QC5MFQD : TopologyByExample.HomeomorphismFixedPointProperty (spUTZY5OSJGWIB) :=
  have _h136 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h137 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factY4JKAKQJQ4AV Shared01.fact2B6SZR7KNOQT («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factHIHS7IBKAZAP : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUTZY5OSJGWIB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factK6ZP6FDQYJS2 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factHBQD4VHIGSBB («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem factDFQ5KEVS323B : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUTZY5OSJGWIB)) :=
  have _h144 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h145 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factKUXIFN5RZK33 factK6ZP6FDQYJS2 Shared01.fact23SI44P6WRE5 Shared01.factY4JKAKQJQ4AV Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factAN6U3RLQNSPA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUTZY5OSJGWIB)) :=
  propLogicHSOW4744KAQM _ _ factUPM4GZR75H7M (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spUTZY5OSJGWIB)))
private theorem fact75ZXZ7AMLAEO : T1Space (spUTZY5OSJGWIB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZOR4BNRAW66J Shared01.fact5GLI347YJ3VN («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact4JJDH5RTKQCU : T2Space (spUTZY5OSJGWIB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMKBUQYRUGJAX Shared01.factE6LKLEVN3DST («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factOGX6RAQO3VAK : CompactSpace (spUTZY5OSJGWIB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJ3UC2RHH7UXC Shared01.factD66FVHDWD7OV («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factGMS5VTBP34D3 : TopologicalSpace.MetrizableSpace (spUTZY5OSJGWIB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBNF5MKGZRWIZ Shared01.factIFD54UPLY4ZX («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact2YOTFKL7XWJZ : ¬(Finite (spUTZY5OSJGWIB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factVLKI4N3OIW5V : T0Space (spUTZY5OSJGWIB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factID4V6FQ3TMB4 Shared01.factXKCA2SNCBRKI («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem factCDIPTDHNGNDY : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factN6IG7SBVAM3P («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact2LT7UEXI4JCJ : ¬(TopologyByExample.RigidSpace (sp7EZATGIPZMKM)) :=
  propLogicJMRY2EAP4NAE _ _ _ factCDIPTDHNGNDY («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factO7V75LEHXZRN : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factIEGXHYGMSNSN («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factVIK3A547QKOA : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7EZATGIPZMKM)) :=
  propLogicJMRY2EAP4NAE _ _ _ factO7V75LEHXZRN («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factHC6RBHJSV7YO : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factXY6QV6IW5PE7 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact2AB7THTOESLS : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7EZATGIPZMKM)) :=
  propLogicJMRY2EAP4NAE _ _ _ factHC6RBHJSV7YO («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factCILMRXYT6XJ2 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factY76TC7AJDGHE («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factMBFTECWQGWIK : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7EZATGIPZMKM)) :=
  propLogicJMRY2EAP4NAE _ _ _ factCILMRXYT6XJ2 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factB7S3UUDPMU5W : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factNB64YOUWEL55 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factMITDNHEOKDMD : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7EZATGIPZMKM)) :=
  propLogicJMRY2EAP4NAE _ _ _ factB7S3UUDPMU5W («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factAG6RS6CO2DXF : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDH3VPJGBKDPK Shared01.factY4JKAKQJQ4AV («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factSRCDS3YB63PN : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact74RRFT5PSA3N Shared01.factD66FVHDWD7OV («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factXMX2BCGASVZ4 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXBZPXOXY5VBP Shared01.factE6LKLEVN3DST («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factI65NTQZKV3X4 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogicB6XQEAJICZUX _ _ _ factSRCDS3YB63PN factXMX2BCGASVZ4 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVJRPSX6ZI6J : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h192 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSC2GYCOA6VYN : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h193 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h193
  have h191 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h191
private theorem factSH4W5IPMEFZZ : TopologyByExample.CompactOpenHomeoGroup (sp7EZATGIPZMKM) :=
  have _h190 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h194 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := conditionSC2GYCOA6VYN
  propLogic53JABZTBZFY3 _ _ _ _ _ Shared01.fact23SI44P6WRE5 factAG6RS6CO2DXF Shared01.factYZHUYVP3R4CV factI65NTQZKV3X4 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factWYYWAMU2ZV3U : ¬(TopologyByExample.HomogeneousSpace (sp7EZATGIPZMKM)) :=
  have _h197 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h198 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := conditionSC2GYCOA6VYN
  propLogic3MBTT7BLW4O5 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 factAG6RS6CO2DXF («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factHY2J25MYPWQH : ¬(TopologyByExample.BihomogeneousSpace (sp7EZATGIPZMKM)) :=
  propLogicHSOW4744KAQM _ _ factWYYWAMU2ZV3U (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7EZATGIPZMKM)))
private theorem factSKAZ2XPKHQ7A : ¬(PreconnectedSpace (sp7EZATGIPZMKM)) :=
  have _h204 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h205 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := conditionSC2GYCOA6VYN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factCCEBB4PJ2GQG : ¬(TotallySeparatedSpace (sp7EZATGIPZMKM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factQWYIRL5TVJV7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7EZATGIPZMKM)) :=
  propLogicYFONIEFLNX4A _ _ _ factSKAZ2XPKHQ7A factCCEBB4PJ2GQG (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7EZATGIPZMKM)) (h2 := h2))
private theorem fact5VSGOP52LR6Q : ¬(DiscreteTopology (sp7EZATGIPZMKM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factY5XQPWWRAX6R : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7EZATGIPZMKM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factSKAZ2XPKHQ7A fact5VSGOP52LR6Q (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7EZATGIPZMKM)) (h2 := h2))
private theorem factVBQPPFLI3JKA : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7EZATGIPZMKM)) :=
  have _h215 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h216 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := conditionSC2GYCOA6VYN
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.fact23SI44P6WRE5 factAG6RS6CO2DXF Shared01.factHP2HSHM6QWXE («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factYKIYSYRZYN5J : ¬(TopologyByExample.OpenOrbitsSpace (sp7EZATGIPZMKM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact2NIWTVD5B5KB : TopologyByExample.HomeomorphismFixedPointProperty (sp7EZATGIPZMKM) :=
  have _h221 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h222 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := conditionSC2GYCOA6VYN
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.fact23SI44P6WRE5 factAG6RS6CO2DXF Shared01.fact2B6SZR7KNOQT («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factBPWBJQTFP5X4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7EZATGIPZMKM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factZXDR3V4YJFH4 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDUF7CBHZXH56 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factHHCQNXTPKPZ3 : ¬(TopologicalSpace.SeparableSpace (sp7EZATGIPZMKM)) :=
  propLogicAHF5TYLWUN4T _ _ _ factZXDR3V4YJFH4 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact6GPOMW4H3FKP : TopologyByExample.CountableDenseHomogeneousSpace (sp7EZATGIPZMKM) :=
  propLogicCMPIRBUYC3IY _ _ factHHCQNXTPKPZ3 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7EZATGIPZMKM)) (h1 := h1))
private theorem factV4HX3PUUS2ZE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7EZATGIPZMKM)) :=
  propLogicHSOW4744KAQM _ _ factHY2J25MYPWQH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7EZATGIPZMKM)))
private theorem factDRCQP4MMSU4C : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPDNMPFDPCCR3 Shared01.fact5GLI347YJ3VN («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factDTAKRKPBMLNV : T1Space (sp7EZATGIPZMKM) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factZOR4BNRAW66J factDRCQP4MMSU4C («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factBK2EFYDPFO52 : T2Space (sp7EZATGIPZMKM) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factMKBUQYRUGJAX factXMX2BCGASVZ4 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factTBAWYPGJH6O4 : CompactSpace (sp7EZATGIPZMKM) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factJ3UC2RHH7UXC factSRCDS3YB63PN («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factMHWXZMF6IWFO : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factC54BGTMKVIZT : ¬(TopologicalSpace.MetrizableSpace (sp7EZATGIPZMKM)) :=
  propLogicAHF5TYLWUN4T _ _ _ factMHWXZMF6IWFO («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factLQX5NJYYIOVY : ¬(Finite (sp7EZATGIPZMKM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factAXQSEXQ7OBXG («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factKZ2IZUMPHVEZ : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH5ZCAIDWEHCY Shared01.factXKCA2SNCBRKI («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem factHOTOOND6DBRG : T0Space (sp7EZATGIPZMKM) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factID4V6FQ3TMB4 factKZ2IZUMPHVEZ («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem factCPUECRMKQTHM : ¬(TopologyByExample.RigidSpace (sp7F3EWR7Y6AH2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factN6IG7SBVAM3P («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factQPB7ZVPLJH3G : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7F3EWR7Y6AH2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factIEGXHYGMSNSN («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact26AANX5BB4RB : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7F3EWR7Y6AH2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factXY6QV6IW5PE7 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factR3UZJ56Z2Y4C : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7F3EWR7Y6AH2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factY76TC7AJDGHE («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factNXZCGF273VWJ : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
private theorem factDKD74WHJFHVG : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7F3EWR7Y6AH2)) :=
  propLogicAQEP42RROULG _ _ _ factNXZCGF273VWJ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factD4KLAPUKPJTX : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
private theorem factT6AZR2K6TSDG : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factD4KLAPUKPJTX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factWCEZ64E6GAFB : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
private theorem fact76G2R5JBCNO3 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
private theorem fact7H52UQXH75RB : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ fact76G2R5JBCNO3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factIVMTW4TBIJ6Z : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogicB6XQEAJICZUX _ _ _ factWCEZ64E6GAFB fact7H52UQXH75RB (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXARRASWL76A2 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h269 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h269
private theorem factDRHKFFPTLUTD : TopologyByExample.CompactOpenHomeoGroup (sp7F3EWR7Y6AH2) :=
  have _h270 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  have _h271 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogic75U42VJDZFPT _ _ _ _ _ factT6AZR2K6TSDG Shared01.factDH3VPJGBKDPK factIVMTW4TBIJ6Z Shared01.factJJ4JKWPA5NVN («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factQXU3QQRZSHPS : ¬(TopologyByExample.HomogeneousSpace (sp7F3EWR7Y6AH2)) :=
  have _h274 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  have _h275 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ factT6AZR2K6TSDG Shared01.factDH3VPJGBKDPK («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factE7W7PCCUCDMG : ¬(TopologyByExample.BihomogeneousSpace (sp7F3EWR7Y6AH2)) :=
  propLogicHSOW4744KAQM _ _ factQXU3QQRZSHPS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7F3EWR7Y6AH2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h281 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h281
private theorem factIFXOATSSSMC4 : ¬(PreconnectedSpace (sp7F3EWR7Y6AH2)) :=
  have _h282 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  have _h283 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factCQBT5SNH5PDG : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
private theorem factET5LM5ULU4KS : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factCQBT5SNH5PDG (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factDTLY32HKDJDC : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factET5LM5ULU4KS (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factLPXT3QRCKVVK : ¬(TotallySeparatedSpace (sp7F3EWR7Y6AH2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDTLY32HKDJDC («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factF5NMQZWW2SLZ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7F3EWR7Y6AH2)) :=
  propLogicYFONIEFLNX4A _ _ _ factIFXOATSSSMC4 factLPXT3QRCKVVK (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7F3EWR7Y6AH2)) (h2 := h2))
private theorem factBN4BXNO5KLUH : ¬(DiscreteTopology (sp7F3EWR7Y6AH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4TP4JYPY73PA («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factNVLWZ6MWYIXV : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7F3EWR7Y6AH2)) :=
  propLogicLWJE4IVQAAPA _ _ _ factIFXOATSSSMC4 factBN4BXNO5KLUH (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7F3EWR7Y6AH2)) (h2 := h2))
private theorem factQJQJBBB2W4F6 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
private theorem factGZQINBWKNT5U : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factQJQJBBB2W4F6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factSQI22LHU7FOE : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factGZQINBWKNT5U (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factLM22PNNAW5D5 : TopologyByExample.FinitelyManyOrbitsSpace (sp7F3EWR7Y6AH2) :=
  propLogicZ5QG5UVBVFQI _ _ _ factSQI22LHU7FOE Shared01.factXTLT5NU2JV7T (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factLURJH3RR3YBY : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
private theorem fact2DQT4EHW4537 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factLURJH3RR3YBY (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factEMVITFTD5FPJ : TopologyByExample.OpenOrbitsSpace (sp7F3EWR7Y6AH2) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2DQT4EHW4537 Shared01.factR34LU2AGCXE6 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factIVT7L2GBGHD6 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
private theorem factKEB4KX7PXFG6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factIVT7L2GBGHD6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factEGUYE6TTBDFU : TopologyByExample.HomeomorphismFixedPointProperty (sp7F3EWR7Y6AH2) :=
  have _h309 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  have _h310 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogicV6SBFFCWOE6F _ _ _ _ factT6AZR2K6TSDG Shared01.factDH3VPJGBKDPK factKEB4KX7PXFG6 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factZC3RABE54X62 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7F3EWR7Y6AH2) :=
  propLogicWZFWVUAVDWQS _ _ _ factLURJH3RR3YBY Shared01.factMAT6XJ6UA4ZX («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factXARYPQLIZTEL : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem factNIS5K6YYDY7D : TopologyByExample.CountableDenseHomogeneousSpace (sp7F3EWR7Y6AH2) :=
  propLogicZ5QG5UVBVFQI _ _ _ factXARYPQLIZTEL Shared01.factGRJIJ5AQMQQA (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factTUK3S3HM7NRD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7F3EWR7Y6AH2)) :=
  propLogicHSOW4744KAQM _ _ factE7W7PCCUCDMG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7F3EWR7Y6AH2)))
private theorem factKYFMI667HXAE : T1Space TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ fact7H52UQXH75RB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factCBSILIMJMTMV : T1Space (sp7F3EWR7Y6AH2) :=
  propLogicWZFWVUAVDWQS _ _ _ factKYFMI667HXAE Shared01.factPDNMPFDPCCR3 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factKEUBRX6LAAP7 : T2Space (sp7F3EWR7Y6AH2) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7H52UQXH75RB Shared01.factXBZPXOXY5VBP («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRBZXCLYOSCHL : CompactSpace (sp7F3EWR7Y6AH2) :=
  propLogicWZFWVUAVDWQS _ _ _ factWCEZ64E6GAFB Shared01.fact74RRFT5PSA3N («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRV3KNTSFBEXN : ¬(TopologicalSpace.MetrizableSpace (sp7F3EWR7Y6AH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factN6QOQELGEIMD : ¬(Finite (sp7F3EWR7Y6AH2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factOBX2YGRBR43L : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factIVT7L2GBGHD6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factCTYZQP4VA6MU : T0Space (sp7F3EWR7Y6AH2) :=
  propLogicWZFWVUAVDWQS _ _ _ factOBX2YGRBR43L Shared01.factH5ZCAIDWEHCY («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact6XJHGOCO2FXC : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogicNXLAYIACK4BU _ _ _ factQJQJBBB2W4F6 factNXZCGF273VWJ (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factUGZTZUBTO3MM : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ fact6XJHGOCO2FXC (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factIDK557ZLLZKD : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factNXZCGF273VWJ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factIVUUPTXQET3E : ¬(Countable TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factCQBT5SNH5PDG (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact7Z4VDUWWYZ6F : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic7P4VMALEVM6E _ _ _ factGZQINBWKNT5U factIVUUPTXQET3E (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factCCCFX7M54ESM : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic7H7YM2OBKUWU _ _ _ _ _ factT6AZR2K6TSDG factWCEZ64E6GAFB fact7H52UQXH75RB factLURJH3RR3YBY (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factY64FJ4A4LSUK : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
private theorem factPWS4SNKSATRS : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane) :=
  propLogicHXGCY2TARWSJ _ _ _ factLURJH3RR3YBY factY64FJ4A4LSUK (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factIJPOXKRQSJOQ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
private theorem factRUPGV5ZY7KHD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factIJPOXKRQSJOQ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factZTF53MYVPP3I : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem factCC32IUHJH2U6 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factZTF53MYVPP3I (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factFEDJ3AUGZU7A : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPYMMTAOSJD4X : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h356 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h355 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) factFEDJ3AUGZU7A h356
    exact h355
private theorem fact5563CPD3UXPA : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
private theorem fact3J3X2C3TZBL7 : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
private theorem factDX4ZITPYDVYV : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem factJGDVWAIVAVR5 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicM2RSJAKNBKPA _ _ _ fact3J3X2C3TZBL7 factDX4ZITPYDVYV (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4VCBVHI4AOW6 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := by
  have h359 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
  exact h359
private theorem factWVNHIFTG4KS6 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  have _h360 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition4VCBVHI4AOW6
  propLogicOXFEYNOTWVKS _ _ _ _ _ factPYMMTAOSJD4X fact5563CPD3UXPA fact3J3X2C3TZBL7 factJGDVWAIVAVR5 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factICYZ4PERGANP : ¬(TopologyByExample.RigidSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factWVNHIFTG4KS6 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factLPMJDQZPF535 : ¬(TopologyByExample.RigidSpace (spZLG26UGMCF4X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factICYZ4PERGANP («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factDV6ZD6BAD2LV : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact3J3X2C3TZBL7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factK7RFDQSC4QFO : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) := TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
private theorem factFT4NA2NZVOXM : ¬(Countable TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factK7RFDQSC4QFO (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factG7IVT5VQOL5D : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDV6ZD6BAD2LV factFT4NA2NZVOXM (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factR3IW3UXV473O : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factG7IVT5VQOL5D (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factZHFNM3EWBEFJ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZLG26UGMCF4X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factR3IW3UXV473O («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact4FPSRSQEBBYF : ¬(TopologyByExample.CountableHomeomorphismGroup (spZLG26UGMCF4X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factG7IVT5VQOL5D («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factKHFPLCIPRWQZ : TopologyByExample.OpenOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic2ONNXVYZFURY _ _ fact3J3X2C3TZBL7 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factLJNXOFD7IUHG : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicILAKSUV5ZV37 _ _ _ fact5563CPD3UXPA factKHFPLCIPRWQZ (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factGCEMSM67NJ3Q : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factPYMMTAOSJD4X (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factIK3M4YEEL3K7 : T0Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGCEMSM67NJ3Q (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factKDSGKVPD6JRP : ¬(DiscreteTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factDX4ZITPYDVYV (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factLYMHXBUJZJGF : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factLJNXOFD7IUHG factIK3M4YEEL3K7 factKDSGKVPD6JRP (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factLHNDB2MTSNFJ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZLG26UGMCF4X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factLYMHXBUJZJGF («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact32A6JNADNNDT : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZLG26UGMCF4X)) :=
  propLogicAQEP42RROULG _ _ _ factNXZCGF273VWJ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factPKEPMTAW37E7 : ¬(TopologyByExample.CompactOpenHomeoGroup (spZLG26UGMCF4X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factWVNHIFTG4KS6 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact7SWGWLUY4MQ2 : TotallySeparatedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicILAKSUV5ZV37 _ _ _ fact5563CPD3UXPA factIK3M4YEEL3K7 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factEB5OVVUBGAE7 : TotallyDisconnectedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact7SWGWLUY4MQ2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factUXRVS2I7XF7Y : ¬(TopologyByExample.HomogeneousSpace (spZLG26UGMCF4X)) :=
  have _h399 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  have _h400 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition4VCBVHI4AOW6
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ factT6AZR2K6TSDG factEB5OVVUBGAE7 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factHLBIXLKVDG35 : ¬(TopologyByExample.BihomogeneousSpace (spZLG26UGMCF4X)) :=
  propLogicHSOW4744KAQM _ _ factUXRVS2I7XF7Y (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZLG26UGMCF4X)))
private theorem fact4WHKQDUGGVRV : ¬(PreconnectedSpace (spZLG26UGMCF4X)) :=
  have _h406 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  have _h407 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition4VCBVHI4AOW6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factACNYJKFJF3QL : ¬(TotallySeparatedSpace (spZLG26UGMCF4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDTLY32HKDJDC («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factA2KDFWPLKYQZ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZLG26UGMCF4X)) :=
  propLogicYFONIEFLNX4A _ _ _ fact4WHKQDUGGVRV factACNYJKFJF3QL (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spZLG26UGMCF4X)) (h2 := h2))
private theorem factEAOZ7GOY76VL : ¬(DiscreteTopology (spZLG26UGMCF4X)) :=
  propLogicEORSNBC7IGRK _ _ _ factKDSGKVPD6JRP («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factJQQ42DR52E3C : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZLG26UGMCF4X)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact4WHKQDUGGVRV factEAOZ7GOY76VL (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZLG26UGMCF4X)) (h2 := h2))
private theorem factVT6JFPROF5B3 : TopologyByExample.FinitelyManyOrbitsSpace (spZLG26UGMCF4X) :=
  propLogicZ5QG5UVBVFQI _ _ _ factSQI22LHU7FOE factDV6ZD6BAD2LV (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factLW6YBPFRTI2H : TopologyByExample.OpenOrbitsSpace (spZLG26UGMCF4X) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2DQT4EHW4537 factKHFPLCIPRWQZ («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factD737KQZZ4YJK : TopologyByExample.HomeomorphismFixedPointProperty (spZLG26UGMCF4X) :=
  have _h421 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  have _h422 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition4VCBVHI4AOW6
  propLogicV6SBFFCWOE6F _ _ _ _ factT6AZR2K6TSDG factEB5OVVUBGAE7 factKEB4KX7PXFG6 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factVY7MIFASBETO : TopologyByExample.StronglyLocallyHomogeneousSpace (spZLG26UGMCF4X) :=
  propLogicWZFWVUAVDWQS _ _ _ factLURJH3RR3YBY factLJNXOFD7IUHG («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factUC77UG3SFKWU : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
private theorem fact3IR6LPZRSCBK : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem factPBVSRLRL5QKR : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact3IR6LPZRSCBK (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factGM6DPNIPENCE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicU7MOJM6DGJGB _ _ _ factUC77UG3SFKWU factPBVSRLRL5QKR (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact35XTAGRLGEOZ : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogicCMPIRBUYC3IY _ _ factGM6DPNIPENCE (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h1 := h1))
private theorem factKMLMKFBYI5JP : TopologyByExample.CountableDenseHomogeneousSpace (spZLG26UGMCF4X) :=
  propLogicZ5QG5UVBVFQI _ _ _ factXARYPQLIZTEL fact35XTAGRLGEOZ (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factQ6JQJ5UCILHC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZLG26UGMCF4X)) :=
  propLogicHSOW4744KAQM _ _ factHLBIXLKVDG35 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZLG26UGMCF4X)))
private theorem factHFT3AMXOOEI2 : T1Space (spZLG26UGMCF4X) :=
  propLogicWZFWVUAVDWQS _ _ _ factKYFMI667HXAE factGCEMSM67NJ3Q («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factBITZVIN65OHO : T2Space (spZLG26UGMCF4X) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7H52UQXH75RB factPYMMTAOSJD4X («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factSBTSMYN7HFZ4 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factDX4ZITPYDVYV (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factNWO55PPGEYJ2 : ¬(CompactSpace (spZLG26UGMCF4X)) :=
  propLogicEORSNBC7IGRK _ _ _ factSBTSMYN7HFZ4 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factVHMQKMFBTGRF : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
private theorem factSBGUICFAR4HF : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factVHMQKMFBTGRF (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factUUWEJR3SCSOZ : ¬(TopologicalSpace.MetrizableSpace (spZLG26UGMCF4X)) :=
  propLogicEORSNBC7IGRK _ _ _ factSBGUICFAR4HF («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factXZ4KMIGZZ43H : ¬(Finite TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factSBTSMYN7HFZ4 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factE3FJZEEH27VD : ¬(Finite (spZLG26UGMCF4X)) :=
  propLogicEORSNBC7IGRK _ _ _ factXZ4KMIGZZ43H («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem factFLHCHTSRQYBI : T0Space (spZLG26UGMCF4X) :=
  propLogicWZFWVUAVDWQS _ _ _ factOBX2YGRBR43L factIK3M4YEEL3K7 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7ZLK43KEZVTT : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := by
  have h455 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nontrivial
  exact h455
private theorem factLPDFGGQPSNWF : ¬(TopologyByExample.RigidSpace (spU5FG5WBGPB6T)) :=
  have _h456 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition7ZLK43KEZVTT
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factLY2ZIT6QNWQ4 : ¬(TopologyByExample.CountableHomeomorphismGroup (spU5FG5WBGPB6T)) :=
  have _h460 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition7ZLK43KEZVTT
  propLogicUPTMO4QO3ZH6 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factV4JJ2XPRCIQQ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spU5FG5WBGPB6T)) :=
  propLogicBTI3WTX5LYSO _ _ factLY2ZIT6QNWQ4 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spU5FG5WBGPB6T)))
private theorem factORCFRWGHOPIC : ¬(TopologyByExample.AbelianHomeomorphismGroup (spU5FG5WBGPB6T)) :=
  have _h464 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition7ZLK43KEZVTT
  propLogicK6Q4DY2NJH63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact5BFCXPTQT6Z3 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spU5FG5WBGPB6T)) :=
  have _h467 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition7ZLK43KEZVTT
  propLogicFX5GQOJ22DN7 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRFVKSWIG4XOP : CompactSpace (spU5FG5WBGPB6T) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact74RRFT5PSA3N («conditional_rule.countable-power-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRPLKHWHRZ3VN : T2Space (spU5FG5WBGPB6T) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factXBZPXOXY5VBP («conditional_rule.countable-power-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRFLQBKA3NHO7 : TopologyByExample.CompactOpenHomeoGroup (spU5FG5WBGPB6T) :=
  propLogicB6XQEAJICZUX _ _ _ factRFVKSWIG4XOP factRPLKHWHRZ3VN (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (spU5FG5WBGPB6T)))
private theorem factU6IXO53AVZ2D : TopologyByExample.HomogeneousSpace (spU5FG5WBGPB6T) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factBEMI7H2UOFFN (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factIQYIEBN6BGNG : TopologyByExample.BihomogeneousSpace (spU5FG5WBGPB6T) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factWKFEV7WKC5MW (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factTDTSJUQJGTXG : TotallySeparatedSpace (spU5FG5WBGPB6T) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factLOSTWWQ4BVHI («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact57GDWDQ7TS24 : TopologyByExample.StronglyTwoHomogeneousSpace (spU5FG5WBGPB6T) :=
  propLogicILAKSUV5ZV37 _ _ _ factTDTSJUQJGTXG factU6IXO53AVZ2D (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (spU5FG5WBGPB6T)))
private theorem fact5K3KU2W2WDSB : ¬(TopologyByExample.UniquelyHomogeneousSpace (spU5FG5WBGPB6T)) :=
  have _h484 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition7ZLK43KEZVTT
  propLogicU7JHYZSAYXI4 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact4TEKT766J5AC : TopologyByExample.FinitelyManyOrbitsSpace (spU5FG5WBGPB6T) :=
  propLogicOVQ5B3QYRHE2 _ _ factU6IXO53AVZ2D (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (spU5FG5WBGPB6T)))
private theorem factYZZESQUEZQ3J : TopologyByExample.OpenOrbitsSpace (spU5FG5WBGPB6T) :=
  propLogic2ONNXVYZFURY _ _ factU6IXO53AVZ2D (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spU5FG5WBGPB6T)))
private theorem fact3C467R3JABAR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spU5FG5WBGPB6T)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factZQZNJ3G72QT6 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact3M7CRTDQZWCC : ZeroDimensionalSpace (spU5FG5WBGPB6T) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact6T573DSU623A («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factQGX3NV36XHKW : TopologyByExample.StronglyLocallyHomogeneousSpace (spU5FG5WBGPB6T) :=
  propLogicILAKSUV5ZV37 _ _ _ fact3M7CRTDQZWCC factYZZESQUEZQ3J (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (spU5FG5WBGPB6T)))
private theorem factBYZYY24MRI4K : ¬(TopologicalSpace.SeparableSpace (spU5FG5WBGPB6T)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factDUF7CBHZXH56 («conditional_rule.countable-power-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factPFLVNJJF4LWO : TopologyByExample.CountableDenseHomogeneousSpace (spU5FG5WBGPB6T) :=
  propLogicCMPIRBUYC3IY _ _ factBYZYY24MRI4K (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spU5FG5WBGPB6T)) (h1 := h1))
private theorem factRASDIWEU5SEH : TopologyByExample.AdmitsTopologicalGroupStructure (spU5FG5WBGPB6T) :=
  propLogicDA662PRTXB2T _ _ Shared01.factMGAIU4XECCI6 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factDR6I4IVW62VC : T1Space (spU5FG5WBGPB6T) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factPDNMPFDPCCR3 («conditional_rule.countable-power-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact5W7G3FFVBN33 : ¬(PreconnectedSpace (spU5FG5WBGPB6T)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCMUIOSWEE3BE («conditional_rule.countable-power-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factYIGDHJOAEQK6 : ¬(TopologicalSpace.MetrizableSpace (spU5FG5WBGPB6T)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factOKM42Z4ZAFMH («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factEPJB3SPL3R3Q : ¬(Subsingleton TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact4TP4JYPY73PA (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factLZWK27QVWQZW : ¬(DiscreteTopology (spU5FG5WBGPB6T)) :=
  propLogicQVVFWS6YJUX6 _ _ factEPJB3SPL3R3Q («conditional_rule.countable-power-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factQMSAWJP2KZUF : ¬(SecondCountableTopology (spU5FG5WBGPB6T)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact2TUTJM4HYS76 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factOAELGAV5YSDX : ¬(Finite (spU5FG5WBGPB6T)) :=
  propLogicHSOW4744KAQM _ _ factQMSAWJP2KZUF (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spU5FG5WBGPB6T)))
private theorem factRS24OJFD7IMQ : T0Space (spU5FG5WBGPB6T) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factH5ZCAIDWEHCY («conditional_rule.countable-power-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factPLUE6QZGIF57 : LocallyCompactSpace Unit :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact7RZSVCYMOY77 Shared01.factUWJ5QALIGAHT (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
private theorem factSTSGGNFX7QDY : Finite Prop := inferInstance
private theorem factNQTVGXHBJKGU : AlexandrovDiscrete Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact64FMN3U2XIXB : LocallyCompactSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factNQTVGXHBJKGU (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
private theorem factKS2D7SQMPTVL : LocallyCompactSpace (Unit ⊕ Prop) :=
  propLogic4VMYNYUZUSO5 _ _ _ factPLUE6QZGIF57 fact64FMN3U2XIXB («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (Prop)))
private theorem factIAUYER5TM5OM : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
private theorem factHHZSQ24LGOSU : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
private theorem factV2SEGZ6QNXF5 : PreconnectedSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factHHZSQ24LGOSU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
private theorem factB75GWCR52KUL : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h530 : Nonempty Unit := inferInstance
  exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVDD6VCF7EWP : Nontrivial Prop := by
  have h532 : Nontrivial Prop := inferInstance
  exact h532
private theorem fact7CSJ6WMWBHS4 : TopologyByExample.RigidSpace (Unit ⊕ Prop) :=
  have _h531 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h533 : Nontrivial Prop := conditionRVDD6VCF7EWP
  propLogicTPEI3UBZXXKH _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT factV2SEGZ6QNXF5 Shared01.factXADWT2GUID4E factB75GWCR52KUL («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Prop)))
private theorem factE3KE2S4RNAYG : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
private theorem factKWIR6O663UA4 : TopologyByExample.RigidSpace (spCT4IZYRQCBME) :=
  propLogicH56F2KAYBLFB _ _ _ _ _ _ _ _ _ _ factKS2D7SQMPTVL factIAUYER5TM5OM fact7CSJ6WMWBHS4 factE3KE2S4RNAYG («conditional_rule.sum-lc-nlc-symmetry» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factQNQMLN4U6IAM : TopologyByExample.FiniteHomeomorphismGroup (spCT4IZYRQCBME) :=
  propLogicOVQ5B3QYRHE2 _ _ factKWIR6O663UA4 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (spCT4IZYRQCBME)))
private theorem factNYYMJL7QVWI4 : TopologyByExample.CountableHomeomorphismGroup (spCT4IZYRQCBME) :=
  propLogicOVQ5B3QYRHE2 _ _ factQNQMLN4U6IAM (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spCT4IZYRQCBME)))
private theorem fact2IZNS47YLVYB : TopologyByExample.AbelianHomeomorphismGroup (spCT4IZYRQCBME) :=
  propLogicOVQ5B3QYRHE2 _ _ factKWIR6O663UA4 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (spCT4IZYRQCBME)))
private theorem factUBQTIRFYAV25 : TopologyByExample.TorsionHomeomorphismGroup (spCT4IZYRQCBME) :=
  propLogic2ONNXVYZFURY _ _ factQNQMLN4U6IAM (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spCT4IZYRQCBME)))
private theorem factCMR3QZ2FQG52 : TopologyByExample.CompactOpenHomeoGroup (spCT4IZYRQCBME) :=
  propLogicOVQ5B3QYRHE2 _ _ factKWIR6O663UA4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (spCT4IZYRQCBME)))
private theorem factI3UFFKVAVLJU : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
private theorem factYER3PTL2AQTT : LocallyConnectedSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factI3UFFKVAVLJU (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
private theorem factDNI2IHTZYOPB : LocallyConnectedSpace (Unit ⊕ Prop) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factZQSFFM3NNBZF factYER3PTL2AQTT («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (Prop)))
private theorem factV6LVSAOMMPZU : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) := TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJLZNQXD5CFH : Nonempty (Unit ⊕ Prop) := by
  have h552 : Nonempty Unit := condition5OMHYXXV3FMG
  let : Nonempty Unit := h552
  have h551 : Nonempty (Unit ⊕ Prop) := inferInstance
  exact h551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6YSRZHWGGGYP : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have h554 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
  exact h554
private theorem factNOOK5W2BMLDO : ¬(TopologyByExample.HomogeneousSpace (spCT4IZYRQCBME)) :=
  have _h553 : Nonempty (Unit ⊕ Prop) := conditionQJLZNQXD5CFH
  have _h555 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition6YSRZHWGGGYP
  propLogic3ER27UTIWHRY _ _ _ factDNI2IHTZYOPB factV6LVSAOMMPZU («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factZ2JRGUGOX6HL : T0Space Prop := inferInstance
private theorem factWYNFISAGTKDM : T0Space (Unit ⊕ Prop) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.fact4D5NKS2MQEVE factZ2JRGUGOX6HL («conditional_rule.sum-t0» (X := (Unit)) (Y := (Prop)))
private theorem factGEJVXAXDYSFB : T0Space TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic2ONNXVYZFURY _ _ factE3KE2S4RNAYG (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factVBYWZ3FDQQBZ : T0Space (spCT4IZYRQCBME) :=
  propLogicWZFWVUAVDWQS _ _ _ factWYNFISAGTKDM factGEJVXAXDYSFB («conditional_rule.sum-t0» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factFZUQTQTVCIBE : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
private theorem factFRMIS4AARUKJ : ¬(T1Space (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ factFZUQTQTVCIBE («conditional_rule.sum-t1» (X := (Unit)) (Y := (Prop)))
private theorem factL3HT34XSJLVB : ¬(T1Space (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFRMIS4AARUKJ («conditional_rule.sum-t1» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factQFMAUAJHBCXI : ¬(TopologyByExample.BihomogeneousSpace (spCT4IZYRQCBME)) :=
  propLogicNXLAYIACK4BU _ _ _ factVBYWZ3FDQQBZ factL3HT34XSJLVB (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spCT4IZYRQCBME)))
private theorem factEW5B27WWMUDV : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
private theorem factPHXEGSEB5GX3 : TopologyByExample.VanDouwenDSpace (Prop) := TopologyByExample.ForbiddenTriples.sierpinski_d
private theorem factLATXZXZSEMB5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPHXEGSEB5GX3 factFZUQTQTVCIBE (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (Prop)) (h2 := h2))
private theorem factFEXNCZSNYLT2 : ¬(IndiscreteTopology Prop) :=
  propLogicHSOW4744KAQM _ _ factLATXZXZSEMB5 (fun _ ↦ «conditional_rule.indiscrete-implies-strongly-2-homogeneous» (X := (Prop)))
private theorem fact3USSQS7RYY4G : ¬(TopologyByExample.SemiregularSpace Prop) :=
  propLogic35ABAMOZBBM3 _ _ _ factEW5B27WWMUDV factFEXNCZSNYLT2 (fun _ _ ↦ «conditional_rule.hyperconnected-semiregular-implies-indiscrete» (X := (Prop)))
private theorem fact4XNP22BVFJEN : ¬(TopologyByExample.SemiregularSpace (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ fact3USSQS7RYY4G («conditional_rule.sum-semiregular» (X := (Unit)) (Y := (Prop)))
private theorem factK37DIOV7H73L : ¬(TopologyByExample.SemiregularSpace (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4XNP22BVFJEN («conditional_rule.sum-semiregular» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factIYXY6WEFVCS5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCT4IZYRQCBME)) :=
  propLogicMOXRQAPASZVF _ _ _ factL3HT34XSJLVB factK37DIOV7H73L (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spCT4IZYRQCBME)) (h2 := h2))
private theorem factYPYAANLERLUV : ¬(PreconnectedSpace (spCT4IZYRQCBME)) :=
  have _h583 : Nonempty (Unit ⊕ Prop) := conditionQJLZNQXD5CFH
  have _h584 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition6YSRZHWGGGYP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factFTGRCUCDQOWD : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost
private theorem factPMOIWSQCAUFM : ¬(DiscreteTopology Prop) :=
  propLogic5WFBFOOQH3TN _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (Prop)))
private theorem factTCVLXANP66PL : ¬(DiscreteTopology (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ factPMOIWSQCAUFM («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Prop)))
private theorem factB7YBQI5T4CVN : ¬(DiscreteTopology (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factTCVLXANP66PL («conditional_rule.sum-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factL4K2RAAQR43E : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCT4IZYRQCBME)) :=
  propLogicLWJE4IVQAAPA _ _ _ factYPYAANLERLUV factB7YBQI5T4CVN (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spCT4IZYRQCBME)) (h2 := h2))
private theorem factFP4FZGMCMRYB : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) := TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_hasCountableDispersionSet
private theorem fact6NDB7WTYJRCF : ¬(Countable TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogicHSOW4744KAQM _ _ factFP4FZGMCMRYB (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factJGRMQLCK2HXJ : ¬(Finite TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact6NDB7WTYJRCF (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact6S2RESE6IVXU : ¬(Finite (spCT4IZYRQCBME)) :=
  propLogicEORSNBC7IGRK _ _ _ factJGRMQLCK2HXJ («conditional_rule.sum-finite» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factOALH2TTYFO4C : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spCT4IZYRQCBME)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKWIR6O663UA4 fact6S2RESE6IVXU (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (spCT4IZYRQCBME)))
private theorem factCZRP6Z6STLJB : TopologyByExample.AlmostDiscreteSpace (Unit ⊕ Prop) := TopologyByExample.point_sierpinski_almost
private theorem factYPFXVPQRHKNC : ¬(TopologyByExample.OpenOrbitsSpace (Unit ⊕ Prop)) :=
  propLogic5WFBFOOQH3TN _ _ factCZRP6Z6STLJB (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (Unit ⊕ Prop)))
private theorem factKGBBNSJ5DDBF : ¬(TopologyByExample.OpenOrbitsSpace (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYPFXVPQRHKNC («conditional_rule.sum-open-orbits» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factXKMLDJ5QJKP7 : ¬(Subsingleton (spCT4IZYRQCBME)) :=
  propLogicBTI3WTX5LYSO _ _ factB7YBQI5T4CVN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spCT4IZYRQCBME)))
private theorem factWMWTR2EJX66O : TopologyByExample.HomeomorphismFixedPointProperty (spCT4IZYRQCBME) :=
  propLogicZAO4KPUPURWI _ _ _ factKWIR6O663UA4 factXKMLDJ5QJKP7 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (spCT4IZYRQCBME)) (h2 := h2))
private theorem factVVWO2PLXBAO2 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic5WFBFOOQH3TN _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (Prop)))
private theorem factLIQCUXW3QU2U : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factVVWO2PLXBAO2 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem factYCAP3HUR2KBQ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ factLIQCUXW3QU2U («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Prop)))
private theorem factFJLDJQPTY5YB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYCAP3HUR2KBQ («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factS64JOFEAZBFQ : SecondCountableTopology Prop :=
  propLogic2ONNXVYZFURY _ _ factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem factTDXQC3H3AVFM : SecondCountableTopology (Unit ⊕ Prop) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factOKPNDP4FG3A3 factS64JOFEAZBFQ («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (Prop)))
private theorem factD7CPWIXAFEDJ : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
private theorem factKMG2EVBZH47E : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic2ONNXVYZFURY _ _ factD7CPWIXAFEDJ (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact4QLMFHH34RQQ : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
private theorem fact6UFVUMHYZOHN : SecondCountableTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogicB6XQEAJICZUX _ _ _ factKMG2EVBZH47E fact4QLMFHH34RQQ (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factY77Z3LVGWNOF : TopologyByExample.ScatteredSpace Unit :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem factVPTWNRAD73TK : TopologyByExample.ScatteredSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (Prop)))
private theorem factT74HWO3TQKRU : TopologyByExample.ScatteredSpace (Unit ⊕ Prop) :=
  propLogic4VMYNYUZUSO5 _ _ _ factY77Z3LVGWNOF factVPTWNRAD73TK («conditional_rule.sum-scattered» (X := (Unit)) (Y := (Prop)))
private theorem factAYOFKHWEHAQE : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCT4IZYRQCBME)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ factTDXQC3H3AVFM fact6UFVUMHYZOHN factT74HWO3TQKRU factTCVLXANP66PL («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factJ4FGQELFPHQT : ¬(R0Space Prop) :=
  propLogicPO62FX7M2V75 _ _ _ factZ2JRGUGOX6HL factFZUQTQTVCIBE (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem factJCFVU2YN62Y3 : ¬(RegularSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factJ4FGQELFPHQT (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
private theorem factKEIV222I7HGC : ¬(CompletelyRegularSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factJCFVU2YN62Y3 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
private theorem factPNPA27UTGG2K : ¬(CompletelyRegularSpace (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ factKEIV222I7HGC («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Prop)))
private theorem factLH4CT3OMLAXO : ¬(CompletelyRegularSpace (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPNPA27UTGG2K («conditional_rule.sum-completely-regular» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factZI57QCGC2HVT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCT4IZYRQCBME)) :=
  propLogicHSOW4744KAQM _ _ factLH4CT3OMLAXO (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spCT4IZYRQCBME)))
private theorem factHTMDBATKG7RS : ¬(T2Space Prop) :=
  propLogicBTI3WTX5LYSO _ _ factFZUQTQTVCIBE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem factQ6LLGCHRVCNG : ¬(T2Space (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ factHTMDBATKG7RS («conditional_rule.sum-t2» (X := (Unit)) (Y := (Prop)))
private theorem factG56W6HJLKNC6 : ¬(T2Space (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQ6LLGCHRVCNG («conditional_rule.sum-t2» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factLR2RQGXBOPZ2 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  have _h654 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition6YSRZHWGGGYP
  propLogicMWKKQGY7A2YT _ _ factIAUYER5TM5OM (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact45EU4OXKVPR4 : ¬(CompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogicHSOW4744KAQM _ _ factLR2RQGXBOPZ2 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem factIRBOHOVCD6IG : ¬(CompactSpace (spCT4IZYRQCBME)) :=
  propLogicEORSNBC7IGRK _ _ _ fact45EU4OXKVPR4 («conditional_rule.sum-compact» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact6YMMFVBHY2VP : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factHTMDBATKG7RS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
private theorem factQVCBV5OHXQ34 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ Prop)) :=
  propLogic7WTFSRG6QWBW _ _ _ fact6YMMFVBHY2VP («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Prop)))
private theorem factW6XTGW6LMH2K : ¬(TopologicalSpace.MetrizableSpace (spCT4IZYRQCBME)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQVCBV5OHXQ34 («conditional_rule.sum-metrizable» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWUU7WSSGOCIQ : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h665 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h664 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicBTI3WTX5LYSO (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact76YJLLETEPHO h665
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factF2JPWD4GX2B2 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h667 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h666 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factWUU7WSSGOCIQ h667
  exact h666
private theorem factLWW62ESZ4CV6 : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL74SISOYR5XQ : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h670 : (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h669 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic7P4VMALEVM6E (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factLWW62ESZ4CV6 Shared01.factLTAGBHTKUEOV h670
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNNPEVKAGCNXQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h671 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h668 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicMOXRQAPASZVF (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factDASTZEBT2F6N factL74SISOYR5XQ h671
  exact h668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factO367GZZ4KWFV : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h673 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h672 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic35ABAMOZBBM3 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact2MUBQA6TFYGG Shared01.fact6MRFNYI7H55C h673
  exact h672
private theorem fact4DBBHUGJLTNR : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYKX4G3MCXHMX : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h675 : (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.second-countable-cdh-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h674 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicNDFIW4KYMVYV (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factLP4GSNQSHKC4 Shared01.factDKS7NG42Q6NL h675
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKOGSTEVRKVZF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h677 : (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h676 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factD5Y2DS2KEIYQ Shared01.factDASTZEBT2F6N h677
  exact h676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNNGW6W7ICLQ3 : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h680 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.countable-implies-omega-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h679 : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic2ONNXVYZFURY (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact2MUBQA6TFYGG h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCKOULUQ3ZPYV : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h682 : (TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.pseudocompact-open-orbits-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h681 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4Y7JZ2XRXGXJ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factNCYQ6VEC3MDJ Shared01.fact76YJLLETEPHO h682
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT2C2BCPJT4V5 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h683 : (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.connected-omega-rothberger-implies-pseudocompact» (X := X) (h2 := h2) : TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h678 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicPO62FX7M2V75 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factNNGW6W7ICLQ3 factCKOULUQ3ZPYV h683
  exact h678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2EJJBLI6ZCKX : ¬(TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM)) := by
  have h685 : (TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM)) → (TopologyByExample.FinitelyManyOrbitsSpace (spHPDXZJO23MZM)) := by
    clear * -
    let X : Type _ := spHPDXZJO23MZM
    intro h1
    let : TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spHPDXZJO23MZM))
  have h684 : ¬(TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM)) := propLogicBTI3WTX5LYSO (TopologyByExample.FinitelyManyOrbitsSpace (spHPDXZJO23MZM)) (TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM)) Shared01.factBUFAJEPDVRM6 h685
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIHEJF57RTOFR : ¬(TopologyByExample.BihomogeneousSpace (spHPDXZJO23MZM)) := by
  have h687 : (TopologyByExample.BihomogeneousSpace (spHPDXZJO23MZM)) → (TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM)) := by
    clear * -
    let X : Type _ := spHPDXZJO23MZM
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spHPDXZJO23MZM) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM))
  have h686 : ¬(TopologyByExample.BihomogeneousSpace (spHPDXZJO23MZM)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spHPDXZJO23MZM)) (TopologyByExample.HomogeneousSpace (spHPDXZJO23MZM)) fact2EJJBLI6ZCKX h687
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTZ6YQH2ZA7UV : ¬(PreirreducibleSpace (spHPDXZJO23MZM)) := by
  have h690 : (((PreirreducibleSpace (spHPDXZJO23MZM)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (spHPDXZJO23MZM)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hyperconnected-summands» (X := X) (Y := Y) : ((PreirreducibleSpace (spHPDXZJO23MZM)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (spHPDXZJO23MZM)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h689 : ¬(PreirreducibleSpace (spHPDXZJO23MZM)) := propLogicJTINVRQPEKBV (PreirreducibleSpace (spHPDXZJO23MZM)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factL74SISOYR5XQ h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7P6BULWSN5D6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spHPDXZJO23MZM)) := by
  have h691 : (TopologyByExample.StronglyTwoHomogeneousSpace (spHPDXZJO23MZM)) → (¬(T2Space (spHPDXZJO23MZM))) → (PreirreducibleSpace (spHPDXZJO23MZM)) := by
    clear * -
    let X : Type _ := spHPDXZJO23MZM
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spHPDXZJO23MZM) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace (spHPDXZJO23MZM))
  have h688 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spHPDXZJO23MZM)) := propLogicMOXRQAPASZVF (PreirreducibleSpace (spHPDXZJO23MZM)) (TopologyByExample.StronglyTwoHomogeneousSpace (spHPDXZJO23MZM)) (T2Space (spHPDXZJO23MZM)) Shared01.factCJA3CNOSRGXH factTZ6YQH2ZA7UV h691
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWRIIYOKJH76S : ¬(TopologyByExample.UniquelyHomogeneousSpace (spHPDXZJO23MZM)) := by
  have h693 : (Countable (spHPDXZJO23MZM)) → (TopologyByExample.UniquelyHomogeneousSpace (spHPDXZJO23MZM)) → (TopologyByExample.CountableHomeomorphismGroup (spHPDXZJO23MZM)) := by
    clear * -
    let X : Type _ := spHPDXZJO23MZM
    intro h1 h2
    let : Countable (spHPDXZJO23MZM) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spHPDXZJO23MZM) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (spHPDXZJO23MZM))
  have h692 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spHPDXZJO23MZM)) := propLogic35ABAMOZBBM3 (Countable (spHPDXZJO23MZM)) (TopologyByExample.CountableHomeomorphismGroup (spHPDXZJO23MZM)) (TopologyByExample.UniquelyHomogeneousSpace (spHPDXZJO23MZM)) Shared01.factFUAMKTCQBH5E Shared01.factZNP2IBMNBKNH h693
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSMILUN5Y6DTD : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h696 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h695 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic7P4VMALEVM6E (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.factJABW5O7GFBRT Shared01.factVOK4WW6H24IE h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY4POPTTKFNST : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spHPDXZJO23MZM)) := by
  have h697 : (((TopologyByExample.HomeomorphismFixedPointProperty (spHPDXZJO23MZM)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (spHPDXZJO23MZM)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h694 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spHPDXZJO23MZM)) := propLogic6XSIBGJM5SVG (TopologyByExample.HomeomorphismFixedPointProperty (spHPDXZJO23MZM)) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) factSMILUN5Y6DTD fact4DBBHUGJLTNR h697
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPXYDUKLDEBP2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) := by
  have h699 : (((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h698 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) := propLogicFKMO4B3AQ6YO (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace (spHPDXZJO23MZM)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factPUWLMJJRPD5Q Shared01.factLP4GSNQSHKC4 Shared01.factIIB4AQ7RBGO6 Shared01.factRHSTYAX2KI6Y h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRAH4YANGXZUC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHPDXZJO23MZM)) := by
  have h701 : (TopologyByExample.AdmitsTopologicalGroupStructure (spHPDXZJO23MZM)) → (CompletelyRegularSpace (spHPDXZJO23MZM)) := by
    clear * -
    let X : Type _ := spHPDXZJO23MZM
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spHPDXZJO23MZM) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spHPDXZJO23MZM))
  have h700 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHPDXZJO23MZM)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spHPDXZJO23MZM)) (CompletelyRegularSpace (spHPDXZJO23MZM)) Shared01.factMOUEHFW7UKLN h701
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factF454JEMJ465N : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h705 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h704 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogicOVQ5B3QYRHE2 (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.factB7FJ26B5GT35 h705
  exact h704
private theorem factU3TVYHCBAMK3 : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTO6WTG7DOEQP : ExtremallyDisconnected (spHPDXZJO23MZM) := by
  have h706 : ((ExtremallyDisconnected (spHPDXZJO23MZM)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-extremally-disconnected» (X := X) (Y := Y) : (ExtremallyDisconnected (spHPDXZJO23MZM)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h703 : ExtremallyDisconnected (spHPDXZJO23MZM) := propLogicEZ2KJRZJYXM4 (ExtremallyDisconnected (spHPDXZJO23MZM)) (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y) factF454JEMJ465N factU3TVYHCBAMK3 h706
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2HLCASZN566O : ¬(PreconnectedSpace (spHPDXZJO23MZM)) := by
  have h707 : (ExtremallyDisconnected (spHPDXZJO23MZM)) → (PreconnectedSpace (spHPDXZJO23MZM)) → (PreirreducibleSpace (spHPDXZJO23MZM)) := by
    clear * -
    let X : Type _ := spHPDXZJO23MZM
    intro h1 h2
    let : ExtremallyDisconnected (spHPDXZJO23MZM) := h1
    let : PreconnectedSpace (spHPDXZJO23MZM) := h2
    exact («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (spHPDXZJO23MZM))
  have h702 : ¬(PreconnectedSpace (spHPDXZJO23MZM)) := propLogicNXLAYIACK4BU (PreconnectedSpace (spHPDXZJO23MZM)) (ExtremallyDisconnected (spHPDXZJO23MZM)) (PreirreducibleSpace (spHPDXZJO23MZM)) factTO6WTG7DOEQP factTZ6YQH2ZA7UV h707
  exact h702
private theorem factVPCG2SKEFMSR : TopologyByExample.RigidSpace TopologyByExample.PuncturedRigidSquareSum.Space := TopologyByExample.PuncturedRigidSquareSum.rigidSpace
private theorem factXTAAKRNGTUOF : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVPCG2SKEFMSR (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factRHSHEPNI3HZ2 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXTAAKRNGTUOF (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact65ANCLUU4HNQ : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVPCG2SKEFMSR (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factJ5YPW6VLUDAW : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogic2ONNXVYZFURY _ _ factXTAAKRNGTUOF (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factAKSH3WAWD6RW : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVPCG2SKEFMSR (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact44MGAEM5YDKX : ¬(∀ S : Set (Set TopologyByExample.PuncturedRigidSquareSum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.PuncturedRigidSquareSum.not_countableChainCondition
private theorem fact3BXOHAG4H5L7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact44MGAEM5YDKX (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact6D6YJT2P6GLR : ¬(Countable TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicHSOW4744KAQM _ _ fact3BXOHAG4H5L7 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact6ZNYOKEF7UV7 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factRHSHEPNI3HZ2 fact6D6YJT2P6GLR (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factHUJWH2S2S66V : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicHSOW4744KAQM _ _ fact6ZNYOKEF7UV7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factGVBXEMYWOAAP : T0Space TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogic2ONNXVYZFURY _ _ factVPCG2SKEFMSR (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factIGMGWRMFBQ3Z : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact44MGAEM5YDKX (fun _ ↦ «conditional_rule.noetherian-implies-ccc» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact7YGKGILUFUY6 : ¬(Finite TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicHSOW4744KAQM _ _ factIGMGWRMFBQ3Z (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factVDU62N6U2Z4W : ¬(DiscreteTopology TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ fact65ANCLUU4HNQ fact7YGKGILUFUY6 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact3WMAXS3VLSKX : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ fact65ANCLUU4HNQ factGVBXEMYWOAAP factVDU62N6U2Z4W (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factIMLQZTXD7PM3 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact6ZNYOKEF7UV7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factHPH76RFGUXAQ : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factRHSHEPNI3HZ2 fact6D6YJT2P6GLR (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factO7L2FMKDXTE4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PuncturedRigidSquareSum.Space := TopologyByExample.PuncturedRigidSquareSum.isCompletelyMetrizableSpace
private theorem factCRYTJBAM2N6Y : TopologicalSpace.MetrizableSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogic2ONNXVYZFURY _ _ factO7L2FMKDXTE4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factZOF37VOKALWV : T2Space TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogic2ONNXVYZFURY _ _ factCRYTJBAM2N6Y (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factLGRVSC6QBB6C : T1Space TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZOF37VOKALWV (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factA4Y4T27MRQ56 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factXTAAKRNGTUOF factLGRVSC6QBB6C factVDU62N6U2Z4W (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factHOJ5FDYYAJX3 : ¬(Subsingleton TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7YGKGILUFUY6 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factRJH6H5KACMQJ : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicZAO4KPUPURWI _ _ _ factVPCG2SKEFMSR factHOJ5FDYYAJX3 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)) (h2 := h2))
private theorem factQ44EAIGGOOUE : FirstCountableTopology TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCRYTJBAM2N6Y (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factI5LR7QCT2QEF : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogic6UZY2UTXHLFN _ _ _ _ _ factQ44EAIGGOOUE factZOF37VOKALWV factJ5YPW6VLUDAW fact7YGKGILUFUY6 (fun _ _ _ _ ↦ «conditional_rule.first-countable-t2-slh-torsion-implies-finite» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factXVB3DGPUM3NG : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
  propLogicCMPIRBUYC3IY _ _ fact3BXOHAG4H5L7 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)) (h1 := h1))
private theorem factMMUZL7X74QCK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicHSOW4744KAQM _ _ factHUJWH2S2S66V (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factIAPDJILS4B7D : ¬(TopologyByExample.DyadicSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact44MGAEM5YDKX (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factVAWRGNGLWRQ5 : ¬(CompactSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCRYTJBAM2N6Y factIAPDJILS4B7D (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem fact6OPT5XBCS6FK : LocallyCompactSpace TopologyByExample.PuncturedRigidSquareSum.Space := TopologyByExample.PuncturedRigidSquareSum.locallyCompactSpace
private theorem fact7VHLFHYWLHEV : ¬(LindelofSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factCRYTJBAM2N6Y fact3BXOHAG4H5L7 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factF2DRQFTANXJQ : ¬(SigmaCompactSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7VHLFHYWLHEV (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
private theorem factQGIEAPHU2R4O : ¬(PreconnectedSpace TopologyByExample.PuncturedRigidSquareSum.Space) :=
  propLogicVDM227JSYIR7 _ _ _ _ fact6OPT5XBCS6FK factCRYTJBAM2N6Y factF2DRQFTANXJQ (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.PuncturedRigidSquareSum.Space)))
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact3LBUU4SROAPM, factZCSZAQ6KQDPL, factRY5CHAJOP5EN, factIDWX5NLFM5CE, factNOFOC46UKTIJ, fact2N5YBKTSWABH, Shared01.factEHLQ5IEGR2SD, factIMOC2TQFDU2U, factF4YBSW3FUFQU, factSZF522CDK3OZ, Shared01.factZT5NLRFF6RBH, Shared01.factRHO73XXTNIQM, Shared01.fact3EBIVY5BB55T, Shared01.fact2O2XJ42J3O4K, Shared01.factKUSPXSQTAEJK, factKSO3GTPWI5GR, Shared01.fact66G4QOUFRHLF, Shared01.factRYYGFH6UI65A, Shared01.fact7ANHAKZLXEJW, Shared01.factFH22RXAPKJKY, Shared01.factULLEJBHPERFR, fact2UYMN22H6UAM, factPCZAYHCPQVZ7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact3LBUU4SROAPM) (dec_false factZCSZAQ6KQDPL) (dec_false factRY5CHAJOP5EN) (dec_false factIDWX5NLFM5CE) (dec_false factNOFOC46UKTIJ) (dec_true fact2N5YBKTSWABH) (dec_false Shared01.factEHLQ5IEGR2SD) (dec_false factIMOC2TQFDU2U) (dec_false factF4YBSW3FUFQU) (dec_false factSZF522CDK3OZ) (dec_true Shared01.factZT5NLRFF6RBH) (dec_false Shared01.factRHO73XXTNIQM) (dec_false Shared01.fact3EBIVY5BB55T) (dec_false Shared01.fact2O2XJ42J3O4K) (dec_false Shared01.factKUSPXSQTAEJK) (dec_false factKSO3GTPWI5GR) (dec_true Shared01.fact66G4QOUFRHLF) (dec_true Shared01.factRYYGFH6UI65A) (dec_false Shared01.fact7ANHAKZLXEJW) (dec_true Shared01.factFH22RXAPKJKY) (dec_true Shared01.factULLEJBHPERFR) (dec_false fact2UYMN22H6UAM) (dec_false factPCZAYHCPQVZ7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, Shared01.factS7NYC2ML6X3B, realises10⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared01.factSQAA5WZHYY7Z, Shared01.factJNZQUIQNP5H4, Shared01.factQD4XOBC7PB3Y, Shared01.factCUE3PJ65QAKL, Shared01.factNB64YOUWEL55, factJZTWBWQGSHLJ, Shared01.factZ4LIDUUYOPXW, factMSWEGO4TOT2V, factM2GSOPWAEMJM, factLTRCYO53QCVZ, Shared01.fact3BELMNYEYRYN, fact7SDTHFRF2TO2, Shared01.factXMEK3QJDUOQB, Shared01.factKALV3EJUHS6L, factVDT2UMRDJT5N, factJJDDGIYBJJG7, Shared01.fact5GLI347YJ3VN, Shared01.factE6LKLEVN3DST, Shared01.factD66FVHDWD7OV, factR65YE3TFKFCS, Shared01.factIFD54UPLY4ZX, Shared01.factM6MNJHGZ2VKI, Shared01.factZIAOTL3BEJVR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared01.factSQAA5WZHYY7Z) (dec_false Shared01.factJNZQUIQNP5H4) (dec_false Shared01.factQD4XOBC7PB3Y) (dec_false Shared01.factCUE3PJ65QAKL) (dec_false Shared01.factNB64YOUWEL55) (dec_true factJZTWBWQGSHLJ) (dec_true Shared01.factZ4LIDUUYOPXW) (dec_true factMSWEGO4TOT2V) (dec_true factM2GSOPWAEMJM) (dec_false factLTRCYO53QCVZ) (dec_true Shared01.fact3BELMNYEYRYN) (dec_true fact7SDTHFRF2TO2) (dec_false Shared01.factXMEK3QJDUOQB) (dec_true Shared01.factKALV3EJUHS6L) (dec_true factVDT2UMRDJT5N) (dec_true factJJDDGIYBJJG7) (dec_true Shared01.fact5GLI347YJ3VN) (dec_true Shared01.factE6LKLEVN3DST) (dec_true Shared01.factD66FVHDWD7OV) (dec_false factR65YE3TFKFCS) (dec_true Shared01.factIFD54UPLY4ZX) (dec_false Shared01.factM6MNJHGZ2VKI) (dec_false Shared01.factZIAOTL3BEJVR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared01.factXKCA2SNCBRKI, realises28⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact4QBIXPC4FX2K, factQSNGKKBWCVVZ, factGOPAUDBGJTH6, fact3SBOG24ZZMUX, factZDO7IUNLLZKW, factQOONG32P3YPU, fact5Y2P4WCE7JEC, fact5EIQ76JSYJBX, factQ2VJYZJF5JCO, factAAAREEI5ATAS, factMB67KKQO5VKI, factN2AHS4JC6X5O, factTMYSG2Z5V5AO, factGRK24VWLJMRH, factE2R7GAD6V63K, factOIJLIO5VY4YO, fact7ZW3ITJ7HNQQ, factBUDPSC5TLGS2, factMPG5YROZ3UGD, fact446MT3KNFPDZ, factJETUFRBOONTD, factK6OMSBUQEZPY, factMFA5B72KH4CY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact4QBIXPC4FX2K) (dec_true factQSNGKKBWCVVZ) (dec_true factGOPAUDBGJTH6) (dec_true fact3SBOG24ZZMUX) (dec_true factZDO7IUNLLZKW) (dec_true factQOONG32P3YPU) (dec_true fact5Y2P4WCE7JEC) (dec_true fact5EIQ76JSYJBX) (dec_true factQ2VJYZJF5JCO) (dec_true factAAAREEI5ATAS) (dec_true factMB67KKQO5VKI) (dec_true factN2AHS4JC6X5O) (dec_false factTMYSG2Z5V5AO) (dec_true factGRK24VWLJMRH) (dec_true factE2R7GAD6V63K) (dec_false factOIJLIO5VY4YO) (dec_true fact7ZW3ITJ7HNQQ) (dec_true factBUDPSC5TLGS2) (dec_true factMPG5YROZ3UGD) (dec_true fact446MT3KNFPDZ) (dec_true factJETUFRBOONTD) (dec_true factK6OMSBUQEZPY) (dec_true factMFA5B72KH4CY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, factNBS4HH4MGIOT, realises55⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact5MB33S6KODGN, factTUKZYJNUI74U, factYW4UW4YOMRKE, factY6EA2PSKIETA, factYOAZWCFAQ7UT, factRW2UV3PQK3SH, factOWAE7ZZBVS5T, factUPM4GZR75H7M, factINZG24KTG2RM, factYOAKVSAYU2VF, fact2QT4SDODW7BO, factU3SH6WGBIESO, factV4VZ5QC5MFQD, factHIHS7IBKAZAP, factDFQ5KEVS323B, factAN6U3RLQNSPA, fact75ZXZ7AMLAEO, fact4JJDH5RTKQCU, factOGX6RAQO3VAK, factFHVVKOTVDWIH, factGMS5VTBP34D3, factDQXGUGIENYG5, fact2YOTFKL7XWJZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact5MB33S6KODGN) (dec_false factTUKZYJNUI74U) (dec_false factYW4UW4YOMRKE) (dec_false factY6EA2PSKIETA) (dec_false factYOAZWCFAQ7UT) (dec_true factRW2UV3PQK3SH) (dec_false factOWAE7ZZBVS5T) (dec_false factUPM4GZR75H7M) (dec_false factINZG24KTG2RM) (dec_false factYOAKVSAYU2VF) (dec_false fact2QT4SDODW7BO) (dec_false factU3SH6WGBIESO) (dec_true factV4VZ5QC5MFQD) (dec_false factHIHS7IBKAZAP) (dec_false factDFQ5KEVS323B) (dec_false factAN6U3RLQNSPA) (dec_true fact75ZXZ7AMLAEO) (dec_true fact4JJDH5RTKQCU) (dec_true factOGX6RAQO3VAK) (dec_false factFHVVKOTVDWIH) (dec_true factGMS5VTBP34D3) (dec_false factDQXGUGIENYG5) (dec_false fact2YOTFKL7XWJZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, factVLKI4N3OIW5V, realises62⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact2LT7UEXI4JCJ, factVIK3A547QKOA, fact2AB7THTOESLS, factMBFTECWQGWIK, factMITDNHEOKDMD, factSH4W5IPMEFZZ, factWYYWAMU2ZV3U, factHY2J25MYPWQH, factQWYIRL5TVJV7, factY5XQPWWRAX6R, factVBQPPFLI3JKA, factYKIYSYRZYN5J, fact2NIWTVD5B5KB, factBPWBJQTFP5X4, fact6GPOMW4H3FKP, factV4HX3PUUS2ZE, factDTAKRKPBMLNV, factBK2EFYDPFO52, factTBAWYPGJH6O4, factSKAZ2XPKHQ7A, factC54BGTMKVIZT, fact5VSGOP52LR6Q, factLQX5NJYYIOVY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact2LT7UEXI4JCJ) (dec_false factVIK3A547QKOA) (dec_false fact2AB7THTOESLS) (dec_false factMBFTECWQGWIK) (dec_false factMITDNHEOKDMD) (dec_true factSH4W5IPMEFZZ) (dec_false factWYYWAMU2ZV3U) (dec_false factHY2J25MYPWQH) (dec_false factQWYIRL5TVJV7) (dec_false factY5XQPWWRAX6R) (dec_false factVBQPPFLI3JKA) (dec_false factYKIYSYRZYN5J) (dec_true fact2NIWTVD5B5KB) (dec_false factBPWBJQTFP5X4) (dec_true fact6GPOMW4H3FKP) (dec_false factV4HX3PUUS2ZE) (dec_true factDTAKRKPBMLNV) (dec_true factBK2EFYDPFO52) (dec_true factTBAWYPGJH6O4) (dec_false factSKAZ2XPKHQ7A) (dec_false factC54BGTMKVIZT) (dec_false fact5VSGOP52LR6Q) (dec_false factLQX5NJYYIOVY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, factHOTOOND6DBRG, realises70⟩
-- 00000100001111101110000: sum(real-projective-plane, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨factCPUECRMKQTHM, factQPB7ZVPLJH3G, fact26AANX5BB4RB, factR3UZJ56Z2Y4C, factDKD74WHJFHVG, factDRHKFFPTLUTD, factQXU3QQRZSHPS, factE7W7PCCUCDMG, factF5NMQZWW2SLZ, factNVLWZ6MWYIXV, factLM22PNNAW5D5, factEMVITFTD5FPJ, factEGUYE6TTBDFU, factZC3RABE54X62, factNIS5K6YYDY7D, factTUK3S3HM7NRD, factCBSILIMJMTMV, factKEUBRX6LAAP7, factRBZXCLYOSCHL, factIFXOATSSSMC4, factRV3KNTSFBEXN, factBN4BXNO5KLUH, factN6QOQELGEIMD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (490528 : Nat).testBit i.val) :=
  Core.mk_realises 490528 (dec_false factCPUECRMKQTHM) (dec_false factQPB7ZVPLJH3G) (dec_false fact26AANX5BB4RB) (dec_false factR3UZJ56Z2Y4C) (dec_false factDKD74WHJFHVG) (dec_true factDRHKFFPTLUTD) (dec_false factQXU3QQRZSHPS) (dec_false factE7W7PCCUCDMG) (dec_false factF5NMQZWW2SLZ) (dec_false factNVLWZ6MWYIXV) (dec_true factLM22PNNAW5D5) (dec_true factEMVITFTD5FPJ) (dec_true factEGUYE6TTBDFU) (dec_true factZC3RABE54X62) (dec_true factNIS5K6YYDY7D) (dec_false factTUK3S3HM7NRD) (dec_true factCBSILIMJMTMV) (dec_true factKEUBRX6LAAP7) (dec_true factRBZXCLYOSCHL) (dec_false factIFXOATSSSMC4) (dec_false factRV3KNTSFBEXN) (dec_false factBN4BXNO5KLUH) (dec_false factN6QOQELGEIMD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (490528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, factCTYZQP4VA6MU, realises73⟩
-- 00000111101111101111100: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (T1Space TopologyByExample.RealProjectivePlane) ∧ (T2Space TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(Finite TopologyByExample.RealProjectivePlane)) := ⟨factUGZTZUBTO3MM, factIDK557ZLLZKD, fact7Z4VDUWWYZ6F, fact6XJHGOCO2FXC, factNXZCGF273VWJ, factIVMTW4TBIJ6Z, factGZQINBWKNT5U, factQJQJBBB2W4F6, factCCCFX7M54ESM, factPWS4SNKSATRS, factSQI22LHU7FOE, fact2DQT4EHW4537, factKEB4KX7PXFG6, factLURJH3RR3YBY, factXARYPQLIZTEL, factRUPGV5ZY7KHD, factKYFMI667HXAE, fact7H52UQXH75RB, factWCEZ64E6GAFB, factT6AZR2K6TSDG, fact76G2R5JBCNO3, factCC32IUHJH2U6, factY64FJ4A4LSUK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  Core.mk_realises 2063840 (dec_false factUGZTZUBTO3MM) (dec_false factIDK557ZLLZKD) (dec_false fact7Z4VDUWWYZ6F) (dec_false fact6XJHGOCO2FXC) (dec_false factNXZCGF273VWJ) (dec_true factIVMTW4TBIJ6Z) (dec_true factGZQINBWKNT5U) (dec_true factQJQJBBB2W4F6) (dec_true factCCCFX7M54ESM) (dec_false factPWS4SNKSATRS) (dec_true factSQI22LHU7FOE) (dec_true fact2DQT4EHW4537) (dec_true factKEB4KX7PXFG6) (dec_true factLURJH3RR3YBY) (dec_true factXARYPQLIZTEL) (dec_false factRUPGV5ZY7KHD) (dec_true factKYFMI667HXAE) (dec_true fact7H52UQXH75RB) (dec_true factWCEZ64E6GAFB) (dec_true factT6AZR2K6TSDG) (dec_true fact76G2R5JBCNO3) (dec_false factCC32IUHJH2U6) (dec_false factY64FJ4A4LSUK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, factOBX2YGRBR43L, realises74⟩
-- 00000000001111101100000: sum(real-projective-plane, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨factLPMJDQZPF535, factZHFNM3EWBEFJ, fact4FPSRSQEBBYF, factLHNDB2MTSNFJ, fact32A6JNADNNDT, factPKEPMTAW37E7, factUXRVS2I7XF7Y, factHLBIXLKVDG35, factA2KDFWPLKYQZ, factJQQ42DR52E3C, factVT6JFPROF5B3, factLW6YBPFRTI2H, factD737KQZZ4YJK, factVY7MIFASBETO, factKMLMKFBYI5JP, factQ6JQJ5UCILHC, factHFT3AMXOOEI2, factBITZVIN65OHO, factNWO55PPGEYJ2, fact4WHKQDUGGVRV, factUUWEJR3SCSOZ, factEAOZ7GOY76VL, factE3FJZEEH27VD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (228352 : Nat).testBit i.val) :=
  Core.mk_realises 228352 (dec_false factLPMJDQZPF535) (dec_false factZHFNM3EWBEFJ) (dec_false fact4FPSRSQEBBYF) (dec_false factLHNDB2MTSNFJ) (dec_false fact32A6JNADNNDT) (dec_false factPKEPMTAW37E7) (dec_false factUXRVS2I7XF7Y) (dec_false factHLBIXLKVDG35) (dec_false factA2KDFWPLKYQZ) (dec_false factJQQ42DR52E3C) (dec_true factVT6JFPROF5B3) (dec_true factLW6YBPFRTI2H) (dec_true factD737KQZZ4YJK) (dec_true factVY7MIFASBETO) (dec_true factKMLMKFBYI5JP) (dec_false factQ6JQJ5UCILHC) (dec_true factHFT3AMXOOEI2) (dec_true factBITZVIN65OHO) (dec_false factNWO55PPGEYJ2) (dec_false fact4WHKQDUGGVRV) (dec_false factUUWEJR3SCSOZ) (dec_false factEAOZ7GOY76VL) (dec_false factE3FJZEEH27VD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (228352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, factFLHCHTSRQYBI, realises118⟩
-- 00000111101101111110000: countable-power(cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T1Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨factLPDFGGQPSNWF, factV4JJ2XPRCIQQ, factLY2ZIT6QNWQ4, factORCFRWGHOPIC, fact5BFCXPTQT6Z3, factRFLQBKA3NHO7, factU6IXO53AVZ2D, factIQYIEBN6BGNG, fact57GDWDQ7TS24, fact5K3KU2W2WDSB, fact4TEKT766J5AC, factYZZESQUEZQ3J, fact3C467R3JABAR, factQGX3NV36XHKW, factPFLVNJJF4LWO, factRASDIWEU5SEH, factDR6I4IVW62VC, factRPLKHWHRZ3VN, factRFVKSWIG4XOP, fact5W7G3FFVBN33, factYIGDHJOAEQK6, factLZWK27QVWQZW, factOAELGAV5YSDX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (519648 : Nat).testBit i.val) :=
  Core.mk_realises 519648 (dec_false factLPDFGGQPSNWF) (dec_false factV4JJ2XPRCIQQ) (dec_false factLY2ZIT6QNWQ4) (dec_false factORCFRWGHOPIC) (dec_false fact5BFCXPTQT6Z3) (dec_true factRFLQBKA3NHO7) (dec_true factU6IXO53AVZ2D) (dec_true factIQYIEBN6BGNG) (dec_true fact57GDWDQ7TS24) (dec_false fact5K3KU2W2WDSB) (dec_true fact4TEKT766J5AC) (dec_true factYZZESQUEZQ3J) (dec_false fact3C467R3JABAR) (dec_true factQGX3NV36XHKW) (dec_true factPFLVNJJF4LWO) (dec_true factRASDIWEU5SEH) (dec_true factDR6I4IVW62VC) (dec_true factRPLKHWHRZ3VN) (dec_true factRFVKSWIG4XOP) (dec_false fact5W7G3FFVBN33) (dec_false factYIGDHJOAEQK6) (dec_false factLZWK27QVWQZW) (dec_false factOAELGAV5YSDX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (519648 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, factRS24OJFD7IMQ, realises161⟩
-- 11111100000010000000000: sum(point-plus-sierpinski, rigid-nowhere-locally-compact-polish)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (TopologyByExample.RigidSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T1Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T2Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(CompactSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(PreconnectedSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(DiscreteTopology ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(Finite ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) := ⟨factKWIR6O663UA4, factQNQMLN4U6IAM, factNYYMJL7QVWI4, fact2IZNS47YLVYB, factUBQTIRFYAV25, factCMR3QZ2FQG52, factNOOK5W2BMLDO, factQFMAUAJHBCXI, factIYXY6WEFVCS5, factL4K2RAAQR43E, factOALH2TTYFO4C, factKGBBNSJ5DDBF, factWMWTR2EJX66O, factFJLDJQPTY5YB, factAYOFKHWEHAQE, factZI57QCGC2HVT, factL3HT34XSJLVB, factG56W6HJLKNC6, factIRBOHOVCD6IG, factYPYAANLERLUV, factW6XTGW6LMH2K, factB7YBQI5T4CVN, fact6S2RESE6IVXU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)) = (fun i ↦ (4159 : Nat).testBit i.val) :=
  Core.mk_realises 4159 (dec_true factKWIR6O663UA4) (dec_true factQNQMLN4U6IAM) (dec_true factNYYMJL7QVWI4) (dec_true fact2IZNS47YLVYB) (dec_true factUBQTIRFYAV25) (dec_true factCMR3QZ2FQG52) (dec_false factNOOK5W2BMLDO) (dec_false factQFMAUAJHBCXI) (dec_false factIYXY6WEFVCS5) (dec_false factL4K2RAAQR43E) (dec_false factOALH2TTYFO4C) (dec_false factKGBBNSJ5DDBF) (dec_true factWMWTR2EJX66O) (dec_false factFJLDJQPTY5YB) (dec_false factAYOFKHWEHAQE) (dec_false factZI57QCGC2HVT) (dec_false factL3HT34XSJLVB) (dec_false factG56W6HJLKNC6) (dec_false factIRBOHOVCD6IG) (dec_false factYPYAANLERLUV) (dec_false factW6XTGW6LMH2K) (dec_false factB7YBQI5T4CVN) (dec_false fact6S2RESE6IVXU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4159 : Nat).testBit i.val) :=
  ⟨((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)), inferInstance, factVBYWZ3FDQQBZ, realises181⟩
-- 00011100000100001000000: periodic-incidence-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := ⟨Shared01.factHIYB4DB4QATG, Shared01.factXCMQPJG3UOEC, Shared01.fact6MRFNYI7H55C, Shared01.fact6BSCJ45W2TYO, Shared01.factHSPJ4BAL3LCY, Shared01.factDDOSPPBUBF6Q, factWUU7WSSGOCIQ, factF2JPWD4GX2B2, factNNPEVKAGCNXQ, factO367GZZ4KWFV, Shared01.fact76YJLLETEPHO, Shared01.factNCYQ6VEC3MDJ, fact4DBBHUGJLTNR, Shared01.factYZRSGHNWLKWM, factYKX4G3MCXHMX, factKOGSTEVRKVZF, Shared01.factMG2GZLBENSWA, Shared01.factDASTZEBT2F6N, Shared01.factLTAGBHTKUEOV, factT2C2BCPJT4V5, Shared01.factDKS7NG42Q6NL, Shared01.fact2P7R3HESZ2CF, Shared01.factBR3KXDTNNW6T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.Spaces.Incidence.Periodic.Y) = (fun i ↦ (67640 : Nat).testBit i.val) :=
  Core.mk_realises 67640 (dec_false Shared01.factHIYB4DB4QATG) (dec_false Shared01.factXCMQPJG3UOEC) (dec_false Shared01.fact6MRFNYI7H55C) (dec_true Shared01.fact6BSCJ45W2TYO) (dec_true Shared01.factHSPJ4BAL3LCY) (dec_true Shared01.factDDOSPPBUBF6Q) (dec_false factWUU7WSSGOCIQ) (dec_false factF2JPWD4GX2B2) (dec_false factNNPEVKAGCNXQ) (dec_false factO367GZZ4KWFV) (dec_false Shared01.fact76YJLLETEPHO) (dec_true Shared01.factNCYQ6VEC3MDJ) (dec_false fact4DBBHUGJLTNR) (dec_false Shared01.factYZRSGHNWLKWM) (dec_false factYKX4G3MCXHMX) (dec_false factKOGSTEVRKVZF) (dec_true Shared01.factMG2GZLBENSWA) (dec_false Shared01.factDASTZEBT2F6N) (dec_false Shared01.factLTAGBHTKUEOV) (dec_false factT2C2BCPJT4V5) (dec_false Shared01.factDKS7NG42Q6NL) (dec_false Shared01.fact2P7R3HESZ2CF) (dec_false Shared01.factBR3KXDTNNW6T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Periodic.Y), inferInstance, Shared01.factD5Y2DS2KEIYQ, realises194⟩
-- 00001100000100001000000: sum(incidence-nonabelian-torsion, periodic-incidence-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) := ⟨Shared01.factI2KY4QA65TGZ, Shared01.factJXPBMY2KWDQR, Shared01.factZNP2IBMNBKNH, Shared01.factL6KVHVO2EGHX, Shared01.factWOTL4KAB2VOR, Shared01.factIOF4YU4KCPCF, fact2EJJBLI6ZCKX, factIHEJF57RTOFR, fact7P6BULWSN5D6, factWRIIYOKJH76S, Shared01.factBUFAJEPDVRM6, Shared01.factNYEA4OZFVBWO, factY4POPTTKFNST, Shared01.factHVWHC4L2B3VL, factPXYDUKLDEBP2, factRAH4YANGXZUC, Shared01.factN3Q2TF2I57VD, Shared01.factCJA3CNOSRGXH, Shared01.factCFYFUCU4DNPT, fact2HLCASZN566O, Shared01.factV5T5XNXJ7KB3, Shared01.fact4LWH42LB5SQL, Shared01.factNUV6Q7SECCAW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) = (fun i ↦ (67632 : Nat).testBit i.val) :=
  Core.mk_realises 67632 (dec_false Shared01.factI2KY4QA65TGZ) (dec_false Shared01.factJXPBMY2KWDQR) (dec_false Shared01.factZNP2IBMNBKNH) (dec_false Shared01.factL6KVHVO2EGHX) (dec_true Shared01.factWOTL4KAB2VOR) (dec_true Shared01.factIOF4YU4KCPCF) (dec_false fact2EJJBLI6ZCKX) (dec_false factIHEJF57RTOFR) (dec_false fact7P6BULWSN5D6) (dec_false factWRIIYOKJH76S) (dec_false Shared01.factBUFAJEPDVRM6) (dec_true Shared01.factNYEA4OZFVBWO) (dec_false factY4POPTTKFNST) (dec_false Shared01.factHVWHC4L2B3VL) (dec_false factPXYDUKLDEBP2) (dec_false factRAH4YANGXZUC) (dec_true Shared01.factN3Q2TF2I57VD) (dec_false Shared01.factCJA3CNOSRGXH) (dec_false Shared01.factCFYFUCU4DNPT) (dec_false fact2HLCASZN566O) (dec_false Shared01.factV5T5XNXJ7KB3) (dec_false Shared01.fact4LWH42LB5SQL) (dec_false Shared01.factNUV6Q7SECCAW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)), inferInstance, Shared01.factJHR5EOMBKP4S, realises196⟩
-- 11111100000010101100100: punctured-rigid-square-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (TopologyByExample.RigidSpace TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (T1Space TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (T2Space TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (¬(CompactSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PuncturedRigidSquareSum.Space) ∧ (¬(DiscreteTopology TopologyByExample.PuncturedRigidSquareSum.Space)) ∧ (¬(Finite TopologyByExample.PuncturedRigidSquareSum.Space)) := ⟨factVPCG2SKEFMSR, factXTAAKRNGTUOF, factRHSHEPNI3HZ2, fact65ANCLUU4HNQ, factJ5YPW6VLUDAW, factAKSH3WAWD6RW, fact6ZNYOKEF7UV7, factHUJWH2S2S66V, fact3WMAXS3VLSKX, factIMLQZTXD7PM3, factHPH76RFGUXAQ, factA4Y4T27MRQ56, factRJH6H5KACMQJ, factI5LR7QCT2QEF, factXVB3DGPUM3NG, factMMUZL7X74QCK, factLGRVSC6QBB6C, factZOF37VOKALWV, factVAWRGNGLWRQ5, factQGIEAPHU2R4O, factCRYTJBAM2N6Y, factVDU62N6U2Z4W, fact7YGKGILUFUY6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow (TopologyByExample.PuncturedRigidSquareSum.Space) = (fun i ↦ (1265727 : Nat).testBit i.val) :=
  Core.mk_realises 1265727 (dec_true factVPCG2SKEFMSR) (dec_true factXTAAKRNGTUOF) (dec_true factRHSHEPNI3HZ2) (dec_true fact65ANCLUU4HNQ) (dec_true factJ5YPW6VLUDAW) (dec_true factAKSH3WAWD6RW) (dec_false fact6ZNYOKEF7UV7) (dec_false factHUJWH2S2S66V) (dec_false fact3WMAXS3VLSKX) (dec_false factIMLQZTXD7PM3) (dec_false factHPH76RFGUXAQ) (dec_false factA4Y4T27MRQ56) (dec_true factRJH6H5KACMQJ) (dec_false factI5LR7QCT2QEF) (dec_true factXVB3DGPUM3NG) (dec_false factMMUZL7X74QCK) (dec_true factLGRVSC6QBB6C) (dec_true factZOF37VOKALWV) (dec_false factVAWRGNGLWRQ5) (dec_false factQGIEAPHU2R4O) (dec_true factCRYTJBAM2N6Y) (dec_false factVDU62N6U2Z4W) (dec_false fact7YGKGILUFUY6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265727 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PuncturedRigidSquareSum.Space), inferInstance, factGVBXEMYWOAAP, realises209⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
